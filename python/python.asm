; Python for the Philips NMS 8245: a small Python in Z80 machine code, after the
; one for the Epson HX-20. What is typed is compiled to bytecode, which vm.asm
; runs.
;
; Values are a tag and a word: three bytes. Whole numbers that fit are the word
; itself; tags from 80h on are the address of an object in the heap. The
; processor's stack is the machine's stack too: it holds nothing but values,
; except while a routine is busy, and then vsp says where they begin. There they
; take four bytes, as push hl, push af puts them; the first one is not used.
; Routines get a value in A, HL, or HL is where it is.
;
; Memory (see msxlib/boot.asm):
;   0000h this program | heap, up | free | stack, down | C000h variables, text
;
; Objects start with 0 size (bit 15: in use, for gc.asm), 2 where it moves to,
; 4 kind; then
;   string    5 the characters
;   number    5 sign, 1: below 0, 6 its bytes, the lowest first: see big.asm
;   fraction  5 the eight bytes of the MSX's calculating part
;   range     5 start, 7 end, 9 step
;   cell      5 next cell, 7 state, 8 value, 11 name: a global variable
;   function  5 its code object, 7 offset in it, 9 number of parameters, 10 how
;             many have a default value, 11 the variables it uses of functions
;             around it: see op_func, last the tuple of default values, if any
;   code      5 bytecode
;   variable  5 next one, 7 address on the stack or 0, 9 value: see openup
;   array     5 its block, 7 number of elements: a list or tuple; a dictionary,
;             key, value, key...; an exception, its type and what goes with it
;   block     5 elements, 3 bytes each

T_INT   equ 0           ; tags
T_BOOL  equ 1
T_NONE  equ 2
T_NAT   equ 3           ; a routine of this program
T_SCR   equ 4           ; a function of this program, in bytecode
T_EXT   equ 5           ; a type of exception
T_FRAME equ 6           ; no values: see op_call; 7 for a method
T_TDZ   equ 8           ; a variable that has no value yet
T_STR   equ 80h
T_BIG   equ 81h
T_FLT   equ 82h
T_RNG   equ 83h
T_FUN   equ 84h
T_LIST  equ 85h
T_TUP   equ 86h
T_DICT  equ 87h
T_EXC   equ 88h
T_KW    equ 89h         ; the name of the value above it, in a call

K_STR   equ 0           ; kinds: also numbers and ranges
K_CELL  equ 1
K_FUNC  equ 2
K_CODE  equ 3
K_UP    equ 4
K_ARR   equ 5
K_VALS  equ 6
HEAD    equ 5
CNAME   equ 11
FSIZE   equ 11
UNLIM   equ 15          ; a routine takes as many values as you like

F_DEF   equ 1           ; state of a cell: the program gave it a value; 0: it has
F_OWN   equ 2           ; none; 2: print and so on

MARGIN  equ 500         ; free bytes below the stack, always
RESERVE equ 3000        ; for the stack and the compiler
CSTACK  equ 1200        ; stack for the compiler
SLOTS   equ 60          ; variables in a function, at most

        include "../msxlib/boot.asm"
        include "../msxlib/console.asm"
        include "../msxlib/files.asm"
        include "../msxlib/draw.asm"
cmdname: db "PYTHON",0
of_this equ of_up               ; no this in Python
        include "../msxlib/prompt.asm"
        include "vm.asm"
        include "arith.asm"
        include "big.asm"
        include "compare.asm"
        include "../msxlib/text.asm"
        include "text.asm"
        include "../msxlib/gc.asm"
        include "../msxlib/function.asm"
        include "../msxlib/array.asm"
        include "array.asm"
        include "error.asm"
        include "../msxlib/try.asm"
        include "string.asm"
        include "script.asm"
        include "builtin.asm"
        include "../msxlib/machine.asm"
        include "../msxlib/float.asm"
        include "float.asm"
        include "../msxlib/emit.asm"
        include "compiler.asm"
        include "statement.asm"
        include "lexer.asm"
        include "../msxlib/lexer.asm"

; ------------------------------------------------------------- the prompt
main:   call screen0
        ld hl,vars : ld de,vars+1 : ld bc,varend-vars-1 : ld (hl),0
        ldir
        call mkchars
        ld hl,t_hello : call puts
        ld hl,n_auto : ld b,11 : call fopen
        ld a,1
        j nc,rp_run
repl:   xor a
rp_run: ld (running),a          ; from a file, not from the keyboard
rp_next: ld sp,STACK
        ld (vsp),sp
        ld hl,keyv : ld b,NTEMPS*3 ; do not keep what nobody uses
rp_0:   ld (hl),0 : inc hl : djnz rp_0
        xor a : ld (comp),a : ld (compnd),a
        ld h,a : ld l,a
        ld (code),hl : ld (ip),hl ; nothing runs
        ld (textlen),hl
        ld hl,(hp) : ld de,GCWHEN ; when there is little left
        add hl,de : ld de,STACK-RESERVE : rst 20h
        call nc,gc
        ld a,(running) : or a
        j nz,rp_file
        call textmode
        ld hl,t_prompt
        j rp_ask
rp_more: ld hl,t_more
rp_ask: call puts
typed:  call readline
        j c,rp_break
        call addline
        j c,rp_full
        ld hl,text : call blank ; nothing typed yet
        j z,repl
        ld a,(compnd) : or a    ; if and so on: until an empty line
        j z,rp_1
        ld a,(lastlen) : or a
        j nz,rp_more
rp_1:   call compile
        j nc,execute
        ld a,(lastlen) : or a   ; the text is not complete: an empty line gives up
        j nz,rp_more
rp_end: ld hl,t_syntax : call puts
        ld hl,t_end : call puts
        call newline
        j repl
rp_break: call newline
        ld hl,e_break
        jp er_msg
rp_full: ld hl,e_mem
        jp error

; A piece of the file: all lines until the next one that starts at the left, and
; is no else or the like. That line waits in lbuf, haveln says so.
rp_file: ld a,(haveln) : or a
        j nz,rf_1
        call fgetline
        j c,repl
        ld hl,lbuf : call blank
        j z,rp_file
rf_1:   ld hl,lbuf : call addline
        j c,rp_full
        xor a : ld (haveln),a
rf_2:   call fgetline
        j c,rf_go               ; the end of the file
        ld a,1 : ld (haveln),a
        ld hl,lbuf : call blank
        j z,rf_1
        ld a,(lbuf) : cp ' '+1
        j c,rf_1
        cp '#'
        j z,rf_1
        cp ')' : j z,rf_1
        cp ']' : j z,rf_1
        cp '}' : j z,rf_1
        ld hl,lbuf : ld (tstart),hl
        ld b,0                  ; else, elif, except, finally
rf_3:   ld a,(hl) : cp 'a'
        j c,rf_4
        inc hl : inc b
        j rf_3
rf_4:   ld a,b : ld (tlen),a
        ld a,KEYS : ld (tok),a
        ld hl,keytab
        ld a,b : or a
        j z,rf_go
        call find
        j c,rf_go
        ld a,(tok)
        cp K_ELSE : j z,rf_1
        cp K_ELIF : j z,rf_1
        cp K_EXCEPT : j z,rf_1
        cp K_FINAL : j z,rf_1
rf_go:  xor a : ld (lastlen),a
        ld hl,text : call blank
        j z,rp_next
        call compile
        j nc,execute
        ld a,(haveln) : or a    ; brackets are still open
        j nz,rf_1
        j rp_end

; Is there only space, or a comment, in the text at HL? Z = 1: yes.
blank:  ld a,(hl) : or a : ret z
        cp '#'
        j z,bl_1
        inc hl
        cp ' '+1
        j c,blank
        ret
bl_1:   inc hl : ld a,(hl) : or a : ret z
        cp 10
        j nz,bl_1
        j blank

t_hello: db "PYTHON for the NMS 8245",10,0
t_prompt: db ">>> ",0
t_more: db "... ",0
t_end:  db "unexpected end",0
n_auto: db "AUTOEXEC.PY"
GCWHEN  equ 4000

chartab equ $                   ; 256 strings of 6 bytes
heap    equ chartab+256*6
        include "vars.asm"
