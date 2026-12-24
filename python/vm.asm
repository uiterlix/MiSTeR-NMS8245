; The machine: bytecode to do. Numbers are even, for optab; the first ones
; have no operand, then come those with one byte, two bytes, the address of an
; object, and more bytes. gc.asm depends on that.
O_POP   equ 0
O_SHOW  equ 2           ; the value of an expression at the prompt
O_NONE  equ 4
O_TRUE  equ 6
O_FALSE equ 8
O_DUP   equ 10
O_DUP2  equ 12
O_TUCK  equ 14          ; a b: b a b
O_NIP   equ 16          ; a b: b
O_ADD   equ 18
O_SUB   equ 20
O_MUL   equ 22
O_DIV   equ 24          ; //
O_MOD   equ 26
O_POW   equ 28
O_AND   equ 30
O_OR    equ 32
O_XOR   equ 34
O_SHL   equ 36
O_SHR   equ 38
O_EQ    equ 40
O_NE    equ 42
O_LT    equ 44
O_GT    equ 46
O_LE    equ 48
O_GE    equ 50
O_IS    equ 52
O_ISNOT equ 54
O_IN    equ 56
O_NOTIN equ 58
O_NOT   equ 60
O_NEG   equ 62
O_POS   equ 64
O_BITNOT equ 66
O_IADD  equ 68          ; +=
O_IMUL  equ 70          ; *=
O_RET   equ 72
O_INDEX equ 74
O_SLICE equ 76
O_PUTI  equ 78          ; object key value
O_STOI  equ 80          ; value object key
O_DELI  equ 82
O_LIST  equ 84          ; a new one
O_DICT  equ 86
O_APPEND equ 88         ; list value: list
O_ITEM  equ 90          ; dictionary key value: dictionary
O_GETIT equ 92          ; starts going through something: see op_iter
O_STR   equ 94          ; as a string
O_FORMAT equ 96         ; value how: string
O_MATCH equ 98          ; exception type: whether it is one
O_THROW equ 100
O_ENDTRY equ 102
O_RETSUB equ 104
O_HALT  equ 106
O_ASSERT equ 108
O_SELF  equ 110         ; for script.asm, until O_SORT
O_TOTUP equ 112
O_SORT  equ 114
O_FDIV  equ 116         ; /
ONE     equ 118
O_INT8  equ 118
O_GETL  equ 120         ; local variables: 256 - 4 * slot
O_PUTL  equ 122
O_DELL  equ 124
O_GETU  equ 126         ; variables of functions around it: place in the function
O_PUTU  equ 128
O_CALL  equ 130         ; how many values
O_CALLM equ 132         ; a method
O_CALLK equ 134         ; with name=value
O_CALLMK equ 136
O_POPN  equ 138         ; bytes
O_TUP   equ 140         ; a tuple of so many values
O_UNPACK equ 142        ; so many values out of one
O_LOCALS equ 144        ; makes so many variables
O_LAPP  equ 146         ; value: to the list in that variable
O_LPUT  equ 148         ; key value: to the dictionary in that variable
O_INCL  equ 150         ; adds 1 to a variable
TWO     equ 152
O_INT16 equ 152
O_JMP   equ 154         ; jumps: from the operand's place
O_LOOP  equ 156
O_JF    equ 158
O_JFK   equ 160         ; jump and keep the value, or drop it: and, or
O_JTK   equ 162
O_ITER  equ 164
O_TRY   equ 166
O_GOSUB equ 168
O_METH  equ 170         ; place in methtab
O_FN    equ 172         ; a function of this program
REF     equ 174
O_TEXT  equ 174
O_BIG   equ 176
O_KW    equ 178
O_FLT   equ 180
O_GETG  equ 182
O_PUTG  equ 184
O_DELG  equ 186
MORE    equ 188
O_FUNC  equ 188         ; see op_func: more bytes follow

        ds (256-($&255))&255
optab:  dw op_pop, op_show, op_none, op_true, op_false, op_dup, op_dup2
        dw op_tuck, op_nip, op_add, op_sub, op_mul, op_div, op_mod
        dw op_pow, op_and, op_or, op_xor, op_shl, op_shr, op_eq
        dw op_ne, op_lt, op_gt, op_le, op_ge, op_is, op_isnot
        dw op_in, op_notin, op_not, op_neg, op_pos, op_bitnot, op_iadd
        dw op_imul, op_ret, op_index, op_slice, op_puti, op_stoi, op_deli
        dw op_list, op_dict, op_append, op_item, op_getit, op_str, op_format
        dw op_match, op_throw, op_endtry, op_retsub, op_halt, op_assert, op_self
        dw op_totup, op_sort, op_fdiv, op_int8, op_getl, op_putl, op_dell, op_getu
        dw op_putu, op_call, op_callm, op_callk, op_callmk, op_popn, op_tup
        dw op_unpack, op_locals, op_lapp, op_lput, op_incl, op_int16, op_jmp
        dw op_loop, op_jf, op_jfk, op_jtk, op_iter, op_try, op_gosub
        dw op_meth, op_fn, op_text, op_big, op_kw, op_flt, op_getg, op_putg
        dw op_delg, op_func

; Instructions that do more than move values begin with this, and end with nextm:
; BC is not theirs, and gc may change where the bytecode is.
enter:  pop hl
        ld (ip),bc
        ld (vsp),sp
        jp (hl)

pushm:  ld bc,(ip)
push:   push hl                 ; the value A, HL
        push af
        j next
nextm:  ld bc,(ip)
        j next
op_pop: pop hl
        pop hl
next:   ld a,(bc) : inc bc
        ld l,a : ld h,optab/256
        ld a,(hl) : inc l
        ld h,(hl) : ld l,a
        jp (hl)

op_halt: jp rp_next

op_popn: ld a,(bc) : inc bc
popb:   ld l,a : ld h,0         ; A bytes off the stack
        add hl,sp : ex de,hl
        ld hl,(open) : ld a,h : or l ; does something use them?
        j nz,pn_1
        ld hl,(handler) : ld a,h : or l
        j z,pn_2
pn_1:   call unwind
pn_2:   ex de,hl
        ld sp,hl
        j next
popbm:  ld bc,(ip)
        j popb

op_show: call enter
        ld hl,1 : add hl,sp
        ld a,(hl) : cp T_NONE
        j z,sh_1
        ld a,1 : ld (screen),a
        call putr
        call newline
sh_1:   ld bc,(ip)
        j op_pop

op_none: ld a,T_NONE
push0:  ld hl,0
        j push
op_false: xor a
        j pushb
op_true: ld a,1
pushb:  ld l,a : ld h,0         ; A as true or false
        ld a,T_BOOL
        j push

op_dup: pop af : pop hl
        push hl : push af
        j push
op_dup2: pop af : pop hl : ld d,a
        pop af : pop ix
        push ix : push af
        push hl : ld e,a : ld a,d : push af
        ld a,e : push ix : push af
        ld a,d
        j push
op_nip: pop af : pop hl
        pop de : pop de
        j push
op_tuck: pop af : pop hl : ld d,a
        pop af : pop ix : ld e,a
        ld a,d : push hl : push af
        ld a,e : push ix : push af
        ld a,d
        j push

op_int8: ld a,(bc) : inc bc
        ld l,a : rlca : sbc a,a : ld h,a
        xor a
        j push
op_int16: xor a
        j ot_1
op_text: ld a,T_STR
        j ot_1
op_big: ld a,T_BIG
        j ot_1
op_flt: ld a,T_FLT
        j ot_1
op_kw:  ld a,T_KW
ot_1:   ld d,a
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld a,d
        j push
op_fn:  ld a,(bc) : inc bc : ld l,a ; a function of this program
        ld a,(bc) : inc bc : ld h,a
        call fntag
        j push
fntag:  push de                 ; A = the tag for its address HL
        ld de,exend : rst 20h : ld a,T_NAT
        j nc,ft_1
        ld de,exts : rst 20h : ld a,T_EXT
        j nc,ft_1
        ld de,scripts : rst 20h : ld a,T_SCR
        j nc,ft_1
        dec a
ft_1:   pop de
        ret

; ---------------------------------------------------------------- variables
; Slot n of a function is 4 * n below the function itself on the stack: first
; the parameters, then the caller's fp and ip, then the other variables.
op_getl: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        ld a,(hl) : cp T_TDZ
        j z,unbound
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        push de
        push af
        j next
unbound: ld (vsp),sp
        ld hl,e_unbound
        jp error

op_putl: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
putx:   pop af : pop de
        ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        j next

op_dell: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        ld a,(hl) : cp T_TDZ
        j z,unbound
        ld (hl),T_TDZ
        j next

op_incl: ld a,(bc) : inc bc     ; for script.asm: never too big
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        inc hl : inc (hl)
        j nz,next
        inc hl : inc (hl)
        j next

op_locals: ld a,(bc) : inc bc
        ld e,a : ld a,T_TDZ
lc_1:   push hl : push af
        dec e
        j nz,lc_1
        j next

op_getg: ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld de,7 : add hl,de
        ld a,(hl) : or a
        j z,gg_no
        inc hl : ld a,(hl)
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        push de
        push af
        j next
gg_no:  or a : sbc hl,de
        ld (vsp),sp
        jp notdef

op_putg: call gcell
        ld de,7 : add hl,de
        ld (hl),F_DEF
        inc hl
        j putx
op_delg: call gcell
        ld de,7 : add hl,de
        ld a,(hl) : cp F_DEF
        j nz,gg_no
        sbc hl,de
        push bc
        call cellinit
        pop bc
        j next
gcell:  ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ret

; -------------------------------------------------------------------- jumps
op_loop: ld a,(INTFLG) : or a
        j nz,lo_brk
op_jmp: ld l,c : ld h,b
        ld e,(hl) : inc hl : ld d,(hl) : dec hl
        add hl,de
        ld c,l : ld b,h
        j next
lo_brk: call stopped
        j z,op_jmp
dobreak: ld hl,e_break
        jp er_msg

op_jf:  pop af : pop hl
        call truth
        j z,op_jmp
skip2:  inc bc : inc bc
        j next

op_jfk: pop af : pop hl
        push hl : push af
        call truth
        j z,op_jmp
drop:   pop hl : pop hl
        j skip2
op_jtk: pop af : pop hl
        push hl : push af
        call truth
        j nz,op_jmp
        j drop

; ---------------------------------------------------------------- functions
; op_callm: below the function is the value it is a method of.
op_callm: ld a,1
        j cl_0
op_call: xor a
cl_0:   ld (mcall),a
        ld a,(bc) : inc bc
cl_n:   ld (argc),a
        ld (ip),bc
        ld l,a : ld h,0
        add hl,hl : add hl,hl : inc hl
        add hl,sp
        ld (callee),hl
        ld a,(hl)
        cp T_FUN
        j z,cl_py
        cp T_SCR
        j z,cl_py
        cp T_NAT
        j z,cl_nat
        ld (vsp),sp
        cp T_EXT
        ld hl,n_exc
        j z,cl_n1
        ld hl,e_fun
        jp error
cl_nat: inc hl : rst 10h
        dec hl : ld a,(hl) : inc hl ; before it: least and most number of values
        ld e,a
        rrca : rrca : rrca : rrca : and 15
        ld d,a
        ld a,(argc) : cp d
        j c,cl_args
        ld d,a
        ld a,e : and 15 : cp UNLIM
        j z,cl_n1
        cp d
        j c,cl_args
cl_n1:  ld (vsp),sp
        call jphl               ; gives A, HL
nret:   ex de,hl : ld c,a       ; the function and what was passed go
        ld hl,(callee) : inc hl : inc hl : inc hl
        ld a,(mcall) : or a
        j z,nr_1
        ld a,4 : rst 28h
nr_1:   ld sp,hl
        push de
        ld a,c : push af
        jp nextm
cl_args: ld (vsp),sp
        ld hl,e_args
        jp error

cl_py:  inc hl : rst 10h
        ld (fn),hl
        ld a,9 : rst 28h        ; as many values as it has parameters?
        ld a,(argc) : cp (hl)
        j nz,cl_def
cl_3:   ld hl,(fp) : push hl    ; the caller
        ld a,T_FRAME : push af
        ld hl,(ip) : ld de,(code)
        or a : sbc hl,de
        push hl
        ld a,(mcall) : add a,T_FRAME : push af
        ld hl,(callee) : ld (fp),hl
        ld hl,(fn) : ld de,5 : add hl,de
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        ld (code),de
        rst 10h : add hl,de
        ld c,l : ld b,h
        ld hl,0 : add hl,sp     ; room for it?
        ld de,(hp) : or a : sbc hl,de
        ld de,MARGIN+300 : sbc hl,de ; an error object must still fit then
        j c,cl_gc
cl_ok:  ld a,(INTFLG) : or a
        jp z,next
        call stopped
        jp z,next
        jp dobreak
cl_gc:  call enter
        call gc
        ld hl,(vsp)
        ld de,(hp) : or a : sbc hl,de
        ld de,MARGIN+400 : sbc hl,de
        ld bc,(ip)
        j nc,cl_ok
        ld hl,e_deep
        jp error

cl_def: j nc,cl_args            ; default values for the ones that are not there
cl_d1:  ld hl,(fn) : ld de,9 : add hl,de
        ld a,(argc) : sub (hl)
        j z,cl_3
        inc hl : add a,(hl)
        j nc,cl_args
        call defval
        rst 18h
        push hl
        push af
        ld hl,argc : inc (hl)
        j cl_d1
defval: ld e,a : ld d,0         ; HL = where default value A of fn is
        ld hl,(callee) : ld a,(hl) : cp T_SCR
        ld hl,v_empty           ; one of ours: an empty tuple
        ret z
        ld hl,(fn)
        push de
        ld e,(hl) : inc hl : ld d,(hl) : dec hl
        add hl,de
        dec hl : ld d,(hl) : dec hl : ld e,(hl)
        ex de,hl
        pop de
        j elem

; With name=value: those are two values each, behind the others. They go to
; kwbuf first.
op_callmk: ld a,1
        j ck_0
op_callk: xor a
ck_0:   ld (mcall),a
        ld (ip),bc
        ld a,(bc)
        ld l,a : ld h,0
        add hl,hl : add hl,hl : inc hl
        add hl,sp
        ld (callee),hl
        ld a,(hl)
        cp T_FUN
        j z,ck_1
        cp T_SCR
        j z,ck_1
        inc hl : rst 10h        ; print knows what to do with them
        ld de,n_print : rst 20h
        ld a,(bc)
        inc bc
        jp z,cl_n
ck_bad: ld (vsp),sp
        ld hl,e_kw
        jp error
ck_1:   inc bc : ld (ip),bc
        inc hl : rst 10h : ld (fn),hl
        ld hl,(callee)
        ld de,-4 : ld b,0
ck_2:   add hl,de               ; until the first name
        ld a,(hl) : cp T_KW
        j z,ck_3
        inc b
        j ck_2
ck_3:   push bc
        ld de,3 : add hl,de     ; the end of the names and values
        ld (tmp),hl
        ex de,hl
        ld hl,2 : add hl,sp
        ex de,hl
        or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        ld de,kwbuf
        ldir
        ld (kwend),de
        pop bc
        ld hl,(tmp) : ld sp,hl
        ld hl,(fn) : ld a,9 : rst 28h
        ld a,(hl) : sub b
        j c,cl_args
        ld b,a                  ; no value yet for the others
        j z,ck_5
        ld a,T_TDZ
ck_4:   push hl : push af
        djnz ck_4
ck_5:   ld hl,(kwend)           ; every pair: value, name
ck_6:   ld de,kwbuf : rst 20h
        j z,ck_10
        ld de,-8 : add hl,de
        push hl
        ld a,6 : rst 28h : rst 10h ; its name
        ld (ent),hl
        ld hl,(fn) : ld de,5 : add hl,de ; the names of the parameters are
        ld e,(hl) : inc hl : ld d,(hl) : inc hl ; before the start
        push hl
        rst 10h : add hl,de : ex de,hl
        pop hl
        inc hl : inc hl : ld b,(hl)
        ld l,b : ld h,0 : ld a,l : add hl,hl : rst 28h ; 3 each
        ex de,hl : or a : sbc hl,de
        ld a,b : or a
        j z,ck_no
        ld c,1
ck_7:   push hl : push bc
        inc hl : rst 10h
        call eqname
        pop bc : pop hl
        j z,ck_8
        inc hl : inc hl : inc hl
        inc c
        djnz ck_7
ck_no:  pop hl
        j ck_bad
ck_8:   ld l,c : ld h,0 : add hl,hl : add hl,hl ; it is this one
        ex de,hl
        ld hl,(callee) : or a : sbc hl,de
        ld a,(hl) : cp T_TDZ
        j nz,ck_no
        ex de,hl
        pop hl : push hl
        inc hl : ldi : ldi : ldi
        pop hl
        j ck_6
ck_10:  xor a : ld (argc),a     ; the others get their default value
ck_11:  ld hl,(fn) : ld de,9 : add hl,de
        ld a,(argc) : cp (hl)
        jp z,cl_3
        ld c,a
        sub (hl) : inc hl : add a,(hl) ; which default value, if C = 1
        push af
        ld l,c : ld h,0 : inc hl : add hl,hl : add hl,hl
        ex de,hl
        ld hl,(callee) : or a : sbc hl,de
        ld a,(hl) : cp T_TDZ
        j nz,ck_12
        pop af
        jp nc,cl_args
        push hl
        call defval
        pop de
        ldi : ldi : ldi
        j ck_13
ck_12:  pop af
ck_13:  ld hl,argc : inc (hl)
        j ck_11

op_ret: pop af : pop hl
        ld (nbuf),a : ld (nbuf+1),hl
        ld de,(fp) : ld (callee),de
        ld hl,(open) : ld a,h : or l
        j nz,rt_2
        ld hl,(handler) : ld a,h : or l
        j z,rt_3
rt_2:   call unwind
rt_3:   ld hl,(callee) : push hl
        inc hl : rst 10h
        ld a,9 : rst 28h
        ld a,(hl) : add a,2
        add a,a : add a,a : ld e,a : ld d,0
        pop hl : or a : sbc hl,de
        ld a,(hl) : sub T_FRAME : ld (mcall),a
        inc hl : ld c,(hl) : inc hl : ld b,(hl)
        inc hl : inc hl : inc hl
        ld e,(hl) : inc hl : ld d,(hl)
        ld (fp),de
        ex de,hl
        inc hl : rst 10h
        ld a,5 : rst 28h : rst 10h
        ld (code),hl
        add hl,bc : ld (ip),hl
        ld hl,(nbuf+1) : ld a,(nbuf)
        jp nret

; The method of the value on top, which stays below it.
op_meth: ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        pop af : push af
        ld d,a
mt_a:   ld a,(hl) : or a
        j z,mt_no
        inc hl
        cp d
        j z,mt_b
        inc hl : inc hl
        j mt_a
mt_b:   rst 10h
        call fntag
        jp push
mt_no:  ld (vsp),sp
        ld hl,e_attr
        jp error

; --------------------------------------------------------- through something
; Two values on the stack: what it goes through, and how far it is: a place or,
; for a range, the next number.
op_getit: pop af : pop hl
        push hl : push af
        cp T_RNG
        j z,gi_1
        cp T_STR
        j z,gi_0
        cp T_LIST
        j c,gi_no
        cp T_EXC
        j nc,gi_no
gi_0:   xor a
        jp push0
gi_1:   ld a,HEAD : rst 28h : rst 10h
        xor a
        jp push
gi_no:  ld (vsp),sp
        ld hl,e_iter
        jp error

op_iter: pop de : pop de        ; the next one, or a jump
        pop af : pop hl
        push hl : push af
        cp T_RNG
        j z,it_rng
        cp T_STR
        j z,it_str
        ld (tmp),hl : ld (tmp2),a
        push de
        ld a,7 : rst 28h : rst 10h
        pop de
        ex de,hl : rst 20h
        j nc,it_end
        ld e,l : ld d,h
        inc de
        ld a,(tmp2) : cp T_DICT ; key, value: two further
        j nz,it_1
        inc de
it_1:   xor a : push de : push af
        ex de,hl
        ld hl,(tmp) : call elem
        rst 18h
it_2:   push hl : push af
        jp skip2
it_end: push hl : push hl
        jp op_jmp
it_str: push hl
        rst 10h : ld a,l : sub HEAD : ld l,a
        j nc,it_s1
        dec h
it_s1:  ex de,hl : rst 20h
        pop de
        j nc,it_end
        ex de,hl : add hl,de
        inc de
        xor a : push de : push af
        ld a,HEAD : rst 28h
        ld a,(hl) : call onechar
        j it_2
it_rng: push bc                 ; DE = the next number
        push de
        ld a,HEAD+2 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        ld c,(hl) : inc hl : ld b,(hl)
        pop hl                  ; HL that number, DE the end, BC the step
        ld a,b : or a
        j m,it_dn
        call scmp
        j nc,it_re
        j it_r1
it_dn:  ex de,hl : call scmp : ex de,hl
        j nc,it_re
it_r1:  push de
        ld e,l : ld d,h
        or a : adc hl,bc
        pop bc
        jp po,it_r3
        ld l,c : ld h,b         ; past the last number there is: the end
it_r3:  pop bc
        xor a : push hl : push af
        push de : push af
        jp skip2
it_re:  pop bc
        jp it_end
