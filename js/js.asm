; JavaScript for the Philips NMS 8245: a small JavaScript in Z80 machine code,
; after the one for the Epson HX-20. What is typed is compiled to bytecode, which
; vm.asm runs. What is not JavaScript's own is in msxlib: Python has it too.
;
; Values are a tag and a word: three bytes. Whole numbers that fit in 16 bits are the
; word itself, all others are a fraction, also when they are whole; tags from 80h
; on are the address of an object in the heap. The processor's stack is the
; machine's stack too: it holds nothing but values, except while a routine is busy,
; and then vsp says where they begin. There they take four bytes, as push hl,
; push af puts them; the first one is not used. Routines get a value in A, HL, or
; HL is where it is.
;
; Memory (see msxlib/boot.asm):
;   0000h this program | heap, up | free | stack, down | C000h variables, text
;
; Objects start with 0 size (bit 15: in use, for gc.asm), 2 where it moves to,
; 4 kind; then
;   string    5 the characters
;   fraction  5 the eight bytes of the MSX's calculating part
;   cell      5 next cell, 7 state, 8 value, 11 name: a global variable
;   function  5 its code object, 7 offset in it, 9 number of parameters, 10 0,
;             11 the variables it uses of functions around it: see op_func
;   code      5 bytecode
;   variable  5 next one, 7 address on the stack or 0, 9 value: see openup
;   array     5 its block, 7 number of elements; an object or error: name, value,
;             name...
;   block     5 elements, 3 bytes each

T_INT   equ 0           ; tags
T_SPEC  equ 1           ; NaN, Infinity, -Infinity: 0, 1, 2
T_UNDEF equ 2
T_NULL  equ 3
T_BOOL  equ 4
T_NAT   equ 5           ; a routine of this program
T_SCR   equ 6           ; a function of this program, in bytecode
T_MOD   equ 7           ; Math and so on
T_FRAME equ 8           ; no values: see op_call; 9 for a method, 10 for new
T_TDZ   equ 11          ; a variable that has no value yet
T_STR   equ 80h
T_FLT   equ 81h
T_FUN   equ 82h
T_OBJ   equ 83h
T_ARR   equ 84h
T_ERR   equ 85h
T_LIST  equ T_ARR       ; what msxlib/array.asm makes

K_STR   equ 0           ; kinds: also fractions
K_CELL  equ 1
K_FUNC  equ 2
K_CODE  equ 3
K_UP    equ 4
K_ARR   equ 5
K_VALS  equ 6
HEAD    equ 5
CNAME   equ 11
FSIZE   equ 11

F_LET   equ 1           ; state of a cell: 0 it does not exist
F_OWN   equ 2           ; print and so on
F_CONST equ 3

MARGIN  equ 500         ; free bytes below the stack, always
RESERVE equ 3000        ; for the stack and the compiler
CSTACK  equ 1600        ; stack for the compiler
SLOTS   equ 60          ; variables in a function, at most

        include "../msxlib/boot.asm"
        include "../msxlib/console.asm"
        include "../msxlib/files.asm"
        include "../msxlib/draw.asm"
cmdname: db "JS",0
        include "../msxlib/prompt.asm"
        include "vm.asm"
        include "value.asm"
        include "arith.asm"
        include "../msxlib/text.asm"
        include "../msxlib/gc.asm"
        include "../msxlib/function.asm"
        include "../msxlib/array.asm"
        include "object.asm"
        include "error.asm"
        include "../msxlib/try.asm"
        include "library.asm"
        include "../msxlib/machine.asm"
        include "../msxlib/float.asm"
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
        ld a,T_UNDEF : ld (result),a
        xor a : ld (comp),a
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
        call readline
        j c,rp_break
        call addline
        j c,rp_full
        ld hl,text : call blank ; nothing typed yet
        j z,repl
        call compile
        j nc,execute
        ld a,(lastlen) : or a   ; the text is not complete: an empty line gives up
        j nz,rp_more
rp_end: call er_syn
        ld hl,t_unexp : call puts
        ld hl,t_end : call puts
        call newline
        j repl
rp_break: call newline
        ld hl,e_break
        jp er_msg
rp_full: ld hl,e_mem
        jp error
op_halt: ld a,(running) : or a  ; it is done
        jp nz,rp_next
        ld a,(result) : cp T_UNDEF
        jp z,rp_next
        call enter
        ld hl,result
        call show
        call newline
        jp rp_next

; A piece of the file: lines until all brackets are closed, and the next line does
; not start with something that belongs to this one. That line waits in lbuf,
; haveln says so.
rp_file: xor a : ld (depthf),a : ld (instr),a
        ld a,(haveln) : or a
        j nz,rf_1
        call fgetline
        j c,repl
        ld hl,lbuf : call blank
        j z,rp_file
rf_1:   ld hl,lbuf : call brackets
        ld hl,lbuf : call addline
        j c,rp_full
        xor a : ld (haveln),a
rf_2:   call fgetline
        j c,rf_go               ; the end of the file
        ld a,1 : ld (haveln),a
        ld a,(depthf) : ld hl,instr : or (hl)
        j nz,rf_1
        ld hl,lbuf : call blank
        j z,rf_1
        ld a,(hl)               ; a comment, or something between two values
        ld hl,contchar : ld bc,contend-contchar
        cpir
        j z,rf_1
        ld hl,lbuf              ; else, catch, finally, while
rf_3:   ld a,(hl) : cp ' '+1
        j nc,rf_4
        inc hl
        j rf_3
rf_4:   ld (tstart),hl
        ld b,0
rf_5:   ld a,(hl) : call letter
        j c,rf_6
        inc hl : inc b
        j rf_5
rf_6:   ld a,b : ld (tlen),a
        or a
        j z,rf_go
        ld a,KEYS : ld (tok),a
        ld hl,keytab
        call find
        j c,rf_go
        ld a,(tok)
        cp K_ELSE : j z,rf_1
        cp K_CATCH : j z,rf_1
        cp K_FINAL : j z,rf_1
        cp K_IN : j z,rf_1
rf_go:  ld a,1 : ld (lastlen),a
        ld hl,text : call blank
        j z,rp_next
        call compile
        j nc,execute
        ld a,(haveln) : or a    ; it is not complete
        j nz,rf_1
        j rp_end
contchar: db ".?:)]}&|+-*/%<>=,"
contend equ $

; Counts the brackets in the line at HL: depthf. instr: 1 in a comment, or the ` of
; a text that is not done.
brackets: ld bc,(depthf-1)      ; B
        ld a,(instr) : or a
        j z,br_1
        dec a
        j z,br_c
        dec hl
br_t:   push bc
        call skiptpl
        pop bc
        ld a,'`'
        j c,br_i
br_1:   ld a,(hl) : or a
        j z,br_x
        inc hl
        cp '(' : j z,br_in
        cp '[' : j z,br_in
        cp '{' : j z,br_in
        cp ')' : j z,br_out
        cp ']' : j z,br_out
        cp '}' : j z,br_out
        cp '"' : j z,br_s
        cp 39 : j z,br_s
        cp '`' : j z,br_b
        cp '/'
        j nz,br_1
        ld a,(hl)
        cp '/'
        j z,br_x
        cp '*'
        j nz,br_1
        inc hl
br_c:   ld a,(hl) : or a
        ld a,1
        j z,br_i
        ld a,(hl) : inc hl
        cp '*'
        j nz,br_c
        ld a,(hl) : cp '/'
        j nz,br_c
        inc hl
        j br_1
br_s:   dec hl
        ld c,a
        call skiptext
        j nc,br_1
br_x:   xor a
br_i:   ld (instr),a
        ld a,b : ld (depthf),a
        ret
br_in:  inc b
        j br_1
br_out: ld a,b : or a
        j z,br_1
        dec b
        j br_1
br_b:   dec hl
        push bc
        call skiptpl
        pop bc
        ld a,'`'
        j c,br_i
        j br_1

; Is there only space in the text at HL? Z = 1: yes, else HL is what there is.
blank:  ld a,(hl) : or a
        ret z
        cp ' '+1
        inc hl
        j c,blank
        dec hl
        or a
        ret

t_hello: db "JAVASCRIPT for the NMS 8245",10,0
t_prompt: db "> ",0
t_more: db ". ",0
t_end:  db "end",0
n_auto: db "AUTOEXEC.JS"
GCWHEN  equ 4000

chartab equ $                   ; 256 strings of 6 bytes
heap    equ chartab+256*6
        include "vars.asm"
