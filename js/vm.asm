; The machine: bytecode to do. Numbers are even, for optab; the first ones
; have no operand, then come those with one byte, two bytes, the address of an
; object, and more bytes. msxlib/gc.asm depends on that.
O_POP   equ 0
O_SETRES equ 2          ; the value of an expression at the prompt
O_UNDEF equ 4
O_NULL  equ 6
O_TRUE  equ 8
O_FALSE equ 10
O_DUP   equ 12
O_DUP2  equ 14
O_ADD   equ 16
O_SUB   equ 18
O_MUL   equ 20
O_DIV   equ 22
O_MOD   equ 24
O_POW   equ 26
O_AND   equ 28
O_OR    equ 30
O_XOR   equ 32
O_SHL   equ 34
O_SHR   equ 36
O_USHR  equ 38
O_EQ    equ 40
O_NE    equ 42
O_SEQ   equ 44
O_SNE   equ 46
O_LT    equ 48
O_GT    equ 50
O_LE    equ 52
O_GE    equ 54
O_NOT   equ 56
O_NEG   equ 58
O_TONUM equ 60
O_BITNOT equ 62
O_TYPEOF equ 64
O_RET   equ 66
O_RETU  equ 68
O_INDEX equ 70
O_LENGTH equ 72
O_INC   equ 74
O_DEC   equ 76
O_HALT  equ 78
O_CTHROW equ 80         ; somebody changes a constant
O_OBJ   equ 82
O_ARR   equ 84
O_APPEND equ 86
O_SETI  equ 88
O_PUTI  equ 90
O_INITI equ 92
O_METHI equ 94
O_THIS  equ 96
O_TDZ   equ 98
O_IN    equ 100
O_DELETE equ 102
O_THROW equ 104
O_ENDTRY equ 106
O_RETSUB equ 108
O_BEGIN equ 110         ; for library.asm, until O_MOVE
O_EACH  equ 112
O_MOVE  equ 114
O_KEYS  equ 116
ONE     equ 118
O_INT8  equ 118
O_GETL  equ 120         ; local variables: 256 - 4 * slot
O_SETL  equ 122         ; a set keeps the value, a put, 2 more, does not
O_PUTL  equ 124
O_INCL  equ 126
O_DECL  equ 128
O_GETU  equ 130         ; variables of functions around it: place in the function
O_SETU  equ 132
O_PUTU  equ 134
O_INCU  equ 136
O_DECU  equ 138
O_CLOSE equ 140         ; the next turn of a loop has its own variable
O_CALL  equ 142
O_CALLM equ 144
O_CALLN equ 146
O_POPN  equ 148         ; bytes
TWO     equ 150
O_INT16 equ 150
O_JMP   equ 152         ; jumps: from the operand's place
O_LOOP  equ 154
O_JF    equ 156
O_JFK   equ 158         ; jump and keep the value, or drop it: && || ??
O_JTK   equ 160
O_JNK   equ 162
O_MORE  equ 164         ; jump
O_NATV  equ 166
O_ITER  equ 168
O_TRY   equ 170
O_GOSUB equ 172
REF     equ 174
O_TEXT  equ 174
O_FLT   equ 176
O_GETG  equ 178
O_SETG  equ 180
O_PUTG  equ 182
O_INCG  equ 184
O_DECG  equ 186
O_DEFG  equ 188
O_DEFC  equ 190
O_VARG  equ 192
O_TYPG  equ 194
O_GETP  equ 196
O_SETP  equ 198
O_PUTP  equ 200
O_INIT  equ 202
O_METH  equ 204
MORE    equ 206
O_FUNC  equ 206         ; see op_func: more bytes follow

        ds (256-($&255))&255
optab:  dw op_pop, op_setres, op_undef, op_null, op_true, op_false, op_dup
        dw op_dup2, op_add, op_sub, op_mul, op_div, op_mod, op_pow
        dw op_and, op_or, op_xor, op_shl, op_shr, op_ushr, op_eq
        dw op_ne, op_seq, op_sne, op_lt, op_gt, op_le, op_ge
        dw op_not, op_neg, op_tonum, op_bitnot, op_typeof, op_ret, op_retu
        dw op_index, op_length, op_inc, op_dec, op_halt, op_cthrow, op_obj
        dw op_arr, op_append, op_seti, op_puti, op_initi, op_methi, op_this
        dw op_tdz, op_in, op_delete, op_throw, op_endtry, op_retsub, op_begin
        dw op_each, op_move, op_keys, op_int8, op_getl, op_setl, op_putl
        dw op_incl, op_decl, op_getu, op_setu, op_putu, op_incu, op_decu
        dw op_close, op_call, op_callm, op_calln, op_popn, op_int16, op_jmp
        dw op_loop, op_jf, op_jfk, op_jtk, op_jnk, op_more, op_natv
        dw op_iter, op_try, op_gosub, op_text, op_flt, op_getg, op_setg
        dw op_putg, op_incg, op_decg, op_defg, op_defc, op_varg, op_typg
        dw op_getp, op_setp, op_putp, op_init, op_meth, op_func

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

op_popn: ld a,(bc) : inc bc
popb:   ld l,a : ld h,0         ; A bytes off the stack
        add hl,sp : ex de,hl
        ld hl,(open) : ld a,h : or l ; does something use them?
        j nz,pnx_1
        ld hl,(handler) : ld a,h : or l
        j z,pnx_2
pnx_1:   call unwind
pnx_2:   ex de,hl
        ld sp,hl
        j next
popbm:  ld bc,(ip)
        j popb

op_setres: pop af : pop hl
        ld (result),a : ld (result+1),hl
        j next

op_undef: ld a,T_UNDEF
push0:  ld hl,0
        j push
op_null: ld a,T_NULL
        j push0
op_tdz: ld a,T_TDZ
        j push0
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

op_int8: ld a,(bc) : inc bc
        ld l,a : rlca : sbc a,a : ld h,a
        xor a
        j push
op_int16: xor a
        j ot_1
op_text: ld a,T_STR
        j ot_1
op_flt: ld a,T_FLT
        j ot_1
op_natv: ld a,T_NAT             ; a routine of this program
ot_1:   ld d,a
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld a,d
        j push

; ---------------------------------------------------------------- variables
; Slot n of a function is 4 * n below the function itself on the stack: first
; the parameters, then the caller's fp and ip, then the other variables.
op_getl: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        ld a,(hl)
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        push de
        push af
        j next

op_putl: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
putx:   pop af : pop de
        ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        j next
op_setl: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
setx:   pop af : pop de
        push de : push af
        ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        j next

op_incl: ld a,(bc)
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        ld a,(hl) : or a
        j nz,ic_l
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        inc de
        ld a,d : cp 80h
        j z,ic_l
        ld (hl),d : dec hl : ld (hl),e
        inc bc
        j next
ic_l:   ld ix,pl_l
        ld de,1
        j inc1
op_decl: ld ix,pl_l
        j dec1
op_incu: ld ix,gup
        j ic_1
op_decu: ld ix,gup
        j dec1
op_incg: ld ix,gvar
ic_1:   ld de,1
        j inc1
op_decg: ld ix,gvar
dec1:   ld de,-1
; Adds DE to a variable. Routine IX, one of those above, says where it is, from the
; operand at BC. For what is not that easy it does so again afterwards: there may
; have been a gc.
inc1:   ld (incv),de
        ld (incrt),ix : ld (incip),bc
        call jpix
        ld a,(hl) : or a
        j nz,ic_2
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        push hl
        ld hl,(incv)
        or a : adc hl,de
        ex de,hl
        pop hl
        jp pe,ic_3
        ld (hl),d : dec hl : ld (hl),e
        j next
ic_3:   dec hl : dec hl
ic_2:   ld (ip),bc
        ld a,(hl) : cp T_TDZ
        j z,unbound
        rst 18h
        push hl : push af       ; x - -1
        ld de,(incv) : ld hl,0 : or a : sbc hl,de
        push hl : xor a : push af
        ld (vsp),sp
        call sub2
        ld de,8 : ex de,hl
        ld bc,(vsp) : add hl,bc : ld sp,hl
        ex de,hl
        push hl : push af       ; (gc does not run from here on)
        ld bc,(incip) : ld ix,(incrt)
        call jpix
        j putx
pl_l:   ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        ret
op_inc: ld hl,-1                ; the value on the stack: x - -1
        j id_1
op_dec: ld hl,1
id_1:   push hl
        xor a : push af
        jp op_sub

op_getg: call cellx
        ld a,(hl) : or a
        j z,gg_no
        inc hl
gg_1:   rst 18h
        j push
gg_no:  ld de,-7 : add hl,de
        ld (vsp),sp
        jp notdef
op_typg: call cellx             ; for typeof: a variable that may not exist
        ld a,(hl) : or a
        jp z,op_undef
        inc hl
        j gg_1

op_putg: call gcell
        j putx
op_setg: call gcell
        jp setx
gcell:  call cellx              ; HL = the value, for an assignment, which makes a
        ld a,(hl) : cp F_CONST  ; variable that is not there
        j z,op_cthrow
        ld (hl),F_LET
        inc hl
        ret
cellx:  ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld a,7 : rst 28h
        ret
gvar:   call cellx
        ld a,(hl) : or a
        j z,gg_no
        cp F_CONST
        j z,op_cthrow
        ld (hl),F_LET
        inc hl
        ret
op_cthrow: ld (vsp),sp
        ld hl,e_const
        jp error
op_defg: ld e,F_LET
        j df_1
op_defc: ld e,F_CONST
df_1:   call cellx
        ld (hl),e
        inc hl
        jp putx
op_varg: call cellx             ; var without a value
        ld a,(hl)
        rrca
        jp c,next
        ld (hl),F_LET
        inc hl
        ld (hl),T_UNDEF
        jp next

; -------------------------------------------------------------------- jumps
op_loop: ld a,(INTFLG) : or a
        j nz,lo_brk
op_jmp: ld l,c : ld h,b
        ld e,(hl) : inc hl : ld d,(hl) : dec hl
        add hl,de
        ld c,l : ld b,h
        jp next
lo_brk: call stopped
        j z,op_jmp
dobreak: ld hl,e_break
        jp er_msg

op_jf:  pop af : pop hl
        call truth
        j z,op_jmp
skip2:  inc bc : inc bc
        jp next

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
op_jnk: pop af : push af
        cp T_UNDEF
        j z,drop
        cp T_NULL
        j z,drop
        j op_jmp

; ---------------------------------------------------------------- functions
; op_callm: below the function is the object it belongs to; op_calln: a new one.
op_calln: ld a,2
        j cl_0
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
        j z,cl_js
        cp T_SCR
        j z,cl_js
        ld (vsp),sp
        cp T_NAT
        j z,cl_nat
        cp T_MOD
        j z,cl_mod
cl_bad: ld hl,e_fun
        jp error
cl_mod: inc hl : rst 10h : rst 10h ; String and so on: what a call does, or 0
        ld a,h : or l
        j z,cl_bad
        j cl_go
cl_nat: inc hl : rst 10h
        ld a,(mcall) : cp 2
        j nz,cl_go
        ld de,n_error : rst 20h
        j c,cl_bad
cl_go:  call jphl               ; gives A, HL
; The answer A, HL: the function and what was passed go.
nret:   ex de,hl : ld c,a
        ld hl,(callee) : inc hl : inc hl : inc hl
        ld a,(mcall) : or a
        j z,nrx_1
        dec a
        j z,nr_2
        ld a,c : cp T_FUN       ; new: the new object, unless it gives another
        j nc,nr_2
        ld sp,hl
        jp nextm
nr_2:   ld a,4 : rst 28h
nrx_1:   ld sp,hl
        push de
        ld a,c : push af
        jp nextm

cl_js:  inc hl : rst 10h
        ld (fn),hl
        ld a,9 : rst 28h        ; as many values as it has parameters
        ld a,(argc) : sub (hl)
        j z,cl_3
        ld b,a
        j c,cl_1
cl_2:   pop hl : pop hl : djnz cl_2
        j cl_3
cl_1:   ld a,T_UNDEF
        ld hl,0
cl_4:   push hl : push af
        inc b
        j nz,cl_4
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

op_retu: ld a,T_UNDEF
        j rt_1
op_ret: pop af : pop hl
rt_1:   ld (nbuf),a : ld (nbuf+1),hl
        ld de,(fp) : ld (callee),de
        ld hl,(open) : ld a,h : or l
        j nz,rt_2
        ld hl,(handler) : ld a,h : or l
        j z,rt_3
rt_2:   call unwind
rt_3:   call frame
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
frame:  ld hl,(fp) : push hl    ; HL = where the function that runs has the caller's ip
        inc hl : rst 10h
        ld a,9 : rst 28h
        ld a,(hl) : add a,2
        add a,a : add a,a : ld e,a : ld d,0
        pop hl : or a : sbc hl,de
        ret

op_this: push bc : call this : pop bc
        jp push
this:   call frame              ; A, HL: undefined, if it is not called as a method
        ld a,(hl) : cp T_FRAME
        ld a,T_UNDEF : ld hl,0
        ret z
        ld hl,(fp) : ld a,4 : rst 28h
        rst 18h
        ret
of_this: ld a,K_UP : ld (akind),a ; for op_func: it never changes, so a copy will do
        ld hl,12 : call alloc
        push hl
        ld a,5 : rst 28h
        ld b,4
of_t1:  ld (hl),0 : inc hl : djnz of_t1
        push hl
        call this
        ex de,hl
        pop hl
        ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        pop hl
        jp of_4

op_setu: call gup
        ld a,(hl) : cp T_TDZ
        j z,unbound
        jp setx
op_close: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de
        inc hl : ex de,hl
        call unwind
        jp next
unbound: ld (vsp),sp
        ld hl,e_early2
        jp error

; --------------------------------------------------------- through something
; for (x of ...): the array or string, and how far it is; a jump at the end.
op_iter: pop de : pop de
        pop af : pop hl
        push hl : push af
        cp T_STR
        j z,it_str
        cp T_ARR
        j nz,it_bad
        ld (tmp),hl
        push de
        ld a,7 : rst 28h : rst 10h
        pop de
        ex de,hl : rst 20h
        j nc,it_end
        ld e,l : ld d,h
        inc de
        xor a : push de : push af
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
it_bad: push hl : push hl
        ld (vsp),sp
        ld hl,e_iter
        jp error
