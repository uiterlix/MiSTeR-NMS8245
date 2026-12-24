; Errors, and try and raise. Where a try starts, three entries go on the stack:
; the last try before it, where to go on, and fp. handler is where they are.

; What went wrong: HL = the type of exception and a text. A try may catch it, but
; not when there is no memory left.
error:  ld a,(comp) : or a
        j nz,er_comp
        ld de,(handler) : ld a,d : or e
        j z,er_msg
        ld de,e_mem : rst 20h
        j z,er_msg
        ld (msgp),hl
        rst 10h : ld (etyp),hl
        ld hl,er_text
er_go:  ld (erout),hl           ; makes an exception of it
        call land
        ld (vsp),sp
        ld hl,(erout) : call build
        call setr2
        j er_r2
er_comp: ld de,e_mem : rst 20h  ; while compiling
        jp z,co_mem
        inc hl : inc hl
        jp cerr
er_msg: ld a,(comp) : or a
        j nz,er_comp
        ld (msgp),hl
        rst 10h : ld (etyp),hl
        ld hl,er_text
er_show: ld (erout),hl          ; or shows it
        ld a,1 : ld (screen),a
        call textline
        ld hl,(etyp) : call outext
        ld hl,(msgp) : inc hl : inc hl
        ld a,(hl) : or a
        j z,errend
        ld hl,t_colon : call outs
        ld hl,(erout) : call jphl
errend: call newline
        ld de,STACK             ; what functions still use of the stack
        call unwind
        jp repl
er_text: ld hl,(msgp) : inc hl : inc hl
        jp outs
textline: call textmode         ; errors start on a line of their own
        ld a,(CSRX) : dec a
        jp nz,newline
        ret
CSRX    equ 0F3DDh

notdef: ld a,T_KW : ld (keyv),a ; HL: the cell of a variable that does not exist
        ld (keyv+1),hl
        ld hl,x_name : ld (etyp),hl
        ld hl,e_type : ld (msgp),hl ; something with a text
        ld hl,(handler) : ld a,h : or l
        ld hl,er_name
        j z,er_show
        j er_go
er_name: ld hl,t_name : call outs
        ld hl,(keyv+1)
        ld a,(hl) : sub CNAME : ld c,a : ld b,0
        ld a,CNAME : rst 28h
        call outn
        ld hl,t_notdef
        jp outs

keyerr: rst 18h                 ; HL: where the key is
        call setr2
        ld hl,x_key : ld (etyp),hl
        ld hl,(handler) : ld a,h : or l
        j nz,ke_1
        ld hl,e_type : ld (msgp),hl
        ld hl,ke_2
        j er_show
ke_1:   call land
        ld (vsp),sp
er_r2:  call newexc             ; an exception with r2
        ld hl,r2 : ld (vslot),hl
        call append
        ld a,T_EXC
        ld hl,(r1+1)
        jp pushm
ke_2:   ld hl,r2
        jp putr

newexc: call newr1              ; r1 = a new exception of type etyp
        ld hl,(etyp) : ld (keyv+1),hl
        ld a,T_EXT : ld (keyv),a
        ld hl,keyv : ld (vslot),hl
        jp append

n_exc:  ld hl,(callee) : inc hl : rst 10h : ld (etyp),hl ; ValueError('...')
        ld a,(argc) : cp 2
        jp nc,cl_args
        call newexc
        ld a,(argc) : or a
        j z,ai_1
        call arg1 : ld (vslot),hl
        call append
ai_1:   ld a,T_EXC
        ld hl,(r1+1)
        ret

op_assert: ld hl,5 : add hl,sp  ; condition, message
        rst 18h
        call truth
        ld a,8
        jp nz,popb
        call enter
        ld hl,x_assert : ld (etyp),hl
        call newexc
        ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,(hl) : cp T_NONE
        call nz,append
        ld hl,(r1+1)
        j th_1

op_throw: call enter
        pop af : pop hl
        cp T_EXC
        j z,th_1
        cp T_EXT
        j nz,th_bad
        ld (etyp),hl            ; the type only
        ld (vsp),sp
        call newexc
        ld hl,(r1+1)
th_1:   ld a,T_EXC : ld (r2),a : ld (r2+1),hl
        ld hl,(handler) : ld a,h : or l
        j z,th_2
        call land
        ld a,(r2) : ld hl,(r2+1)
        jp pushm
th_bad: ld hl,e_raise
        jp error
th_2:   ld a,1 : ld (screen),a
        call textline
        ld hl,(r2+1) : ld de,0 : call elem
        inc hl : rst 10h : call outext
        ld hl,(r2+1) : call count
        ld a,l : cp 2
        jp nz,errend
        ld hl,t_colon : call outs
        ld hl,r2 : call put
        jp errend

; Is the exception, below, of the type on top, or of one in that tuple?
op_match: call enter
        ld hl,(vsp) : ld a,6 : rst 28h : rst 10h
        ld de,0 : call elem
        inc hl : rst 10h : ld (tmp3),hl
        ld hl,(vsp) : inc hl
        call istypes
        ld a,0
        j nz,ma_1
        inc a
ma_1:   ld bc,(ip)
        jp setb2
istypes: ld a,(hl) : cp T_TUP   ; Z = 1: tmp3 is of the type at HL, or of one of them
        j nz,istype
        inc hl : rst 10h
        push hl
        call count
        ld b,l
        pop hl
        ld de,0 : call elem
        ld a,b : or a
        j z,it_no
ist_1:   push bc : push hl
        call istype
        pop hl : pop bc
        ret z
        inc hl : inc hl : inc hl
        djnz ist_1
it_no:  or 1
        ret
istype: ld a,(hl) : cp T_EXT    ; the same for one
        j nz,th_bad
        inc hl : rst 10h : ex de,hl
        ld hl,(tmp3)
it_a:   rst 20h
        ret z
        rst 10h
        ld a,h : or l
        j nz,it_a
        j it_no

t_name: db "name '",0
t_notdef: db "' is not defined",0
e_mem:  dw x_mem
        db "no memory left",0
e_break: dw x_kbd
        db 0
e_io:   dw x_os
        db "disk error",0
e_file: dw x_nofile
        db "no such file",0
e_line: dw x_syntax
        db "line too long",0
e_big:  dw x_over
        db "number too big",0
e_zero: dw x_zero
        db "division by zero",0
e_neg:  dw x_value
        db "negative number",0
e_math: dw x_value
        db "math domain error",0
e_step: dw x_value
        db "step is 0",0
e_unpack: dw x_value
        db "wrong number of values",0
e_notin: dw x_value
        db "not in list",0
e_nosub: dw x_value
        db "not found",0
e_nosep: dw x_value
        db "empty separator",0
e_empty: dw x_value
        db "empty",0
e_lit:  dw x_value
        db "not a number",0
e_format: dw x_value
        db "invalid format",0
e_char: dw x_value
        db "not in 0-255",0
e_type: dw x_type
        db "wrong type",0
e_order: dw x_type
        db "no order between these",0
e_str:  dw x_type
        db "not a str",0
e_fun:  dw x_type
        db "not callable",0
e_args: dw x_type
        db "wrong number of arguments",0
e_kw:   dw x_type
        db "wrong keyword argument",0
e_iter: dw x_type
        db "not iterable",0
e_index: dw x_type
        db "not subscriptable",0
e_item: dw x_type
        db "cannot assign items",0
e_key:  dw x_type
        db "index is no int",0
e_hash: dw x_type
        db "unhashable",0
e_imul: dw x_type
        db "no *= for a list",0
e_raise: dw x_type
        db "no exception",0
e_range: dw x_index
        db "index out of range",0
e_attr: dw x_attr
        db "no such method",0
e_unbound: dw x_unbound
        db "variable has no value",0
e_deep: dw x_recur
        db "too many calls",0
