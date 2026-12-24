; Arithmetic with whole numbers that fit in 16 bits. Everything else, also an
; answer that does not fit, goes to big.asm and float.asm, or is for strings and
; lists.

; Is the value A, HL false? Z = 1: yes. BC and DE stay.
truth:  cp T_NONE
        ret z
        j nc,tr_1
        ld a,h : or l
        ret
tr_1:   cp T_STR
        j c,tr_yes
        j z,tr_str
        cp T_FLT
        j c,tr_yes
        j z,tr_flt
        cp T_LIST
        j c,tr_rng
        cp T_EXC
        j nc,tr_yes
        ld a,7 : rst 28h : rst 10h
        ld a,h : or l
        ret
tr_rng: cp T_RNG
        j nz,tr_yes
        push bc : push de
        call nl_rng
        ld a,h : or l
        pop de : pop bc
        ret
tr_yes: or 1
        ret
tr_flt: ld a,HEAD : rst 28h
        ld a,(hl) : or a
        ret
tr_str: ld a,(hl) : sub HEAD : inc hl : or (hl)
        ret

; Is A the tag of a number? C = 1: yes, one of 16 bits; Z = 1: a bigger one or a
; fraction.
isnum:  cp T_BOOL+1
        ret c
        cp T_BIG
        ret z
        cp T_FLT
        ret z
        or a
        ret

scmp:   ld a,h : xor d          ; C = 1: HL is below DE, with their signs
        j m,sm_1
        or a : sbc hl,de : add hl,de
        ret
sm_1:   ld a,h : or 1 : rlca
        ret
neghl:  xor a : sub l : ld l,a : sbc a,a : sub h : ld h,a
        ret
negde:  xor a : sub e : ld e,a : sbc a,a : sub d : ld d,a
        ret

; The answer A, HL instead of two values, or one.
two1:   ld de,8
tw_1:   ld c,a
        ex de,hl
        ld a,(vsp) : add a,l : ld l,a
        ld a,(vsp+1) : adc a,h : ld h,a
        ld sp,hl
        push de
        ld a,c : push af
        jp nextm
one1:   ld de,4
        j tw_1

; Puts back two values: D, HL on top of E and what is on the stack. On to IX.
repush: ld a,e : push af
        push hl
        ld a,d : push af
        jp (ix)

op_add: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,ad_1
        pop de
        adc hl,de
        jp pe,ad_2
        push hl : push af
        jp next
ad_2:   or a : sbc hl,de        ; too big
        push de : xor a : push af
        push hl : push af
        j ad_big
ad_1:   ld ix,ad_3
        j repush
ad_3:   ld a,d : cp e
        j nz,ad_big
        cp T_STR
        j z,ad_str
        cp T_LIST
        jp z,arradd
        cp T_TUP
        jp z,arradd
ad_big: call enter
        jp bigadd
ad_str: call enter
        ld hl,cat
        call build
        j two1
cat:    ld hl,(vsp) : ld de,5 : add hl,de
        call outstr
        ld hl,(vsp) : inc hl
        jp outstr

op_sub: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,su_1
        ex de,hl : pop hl
        sbc hl,de
        jp pe,su_2
        push hl : push af
        jp next
su_2:   add hl,de
        push hl : xor a : push af
        push de : push af
        j su_big
su_1:   ld ix,su_big
        j repush
su_big: call enter
        jp bigsub

op_neg: call under0             ; 0 - x
        j op_sub
op_pos: call under0
        j op_add
under0: pop ix                  ; puts a 0 below the value
        pop af : pop de
        ld hl,0 : push hl
        ld l,a : xor a : push af
        push de : ld a,l : push af
        jp (ix)

op_imul: pop af : push af
        ld hl,5 : add hl,sp
        ld a,(hl) : cp T_LIST
        j nz,op_mul
        ld (vsp),sp
        ld hl,e_imul
        jp error
op_mul: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,mu_s
        pop de
        push de : push af
        push hl : push af
        push bc
        ld a,h : xor d : ld (neg),a
        bit 7,h : call nz,neghl
        bit 7,d : call nz,negde
        ld a,h : or a           ; one of them must fit in a byte
        j z,mu_1
        ex de,hl
        ld a,h : or a
        j nz,mu_no
mu_1:   ld a,l                  ; A * DE
        ld hl,0
        ld b,8
mu_2:   add hl,hl
        j c,mu_no
        rlca
        j nc,mu_3
        add hl,de
        j c,mu_no
mu_3:   djnz mu_2
        ld a,(neg) : rlca
        j c,mu_4
        bit 7,h
        j nz,mu_no
        j mu_5
mu_4:   dec hl : bit 7,h : inc hl
        j nz,mu_no
        call neghl
mu_5:   pop bc
        pop af : pop de : pop de : pop de
        push hl : push af
        jp next
mu_no:  pop bc
mu_big: call enter
        jp bigmul
mu_s:   ld ix,mu_s1             ; string * 3 and so on
        j repush
mu_s1:  call seqtag
        j z,mu_s2               ; D: the tag on top, E: the other
        ld a,e : call seqtag
        j nz,mu_big
        ld a,d
        cp T_NONE
        j nc,mu_big
        call enter
        j mu_s3
mu_s2:  ld a,e : cp T_NONE      ; the other way round
        j nc,mu_big
        call enter
        pop af : pop hl
        ld d,a : pop af : pop bc : ld e,a
        ld a,d : push hl : push af
        ld a,e : push bc : push af
mu_s3:  jp seqmul
seqtag: cp T_STR                ; Z = 1: A is the tag of a string, list or tuple
        ret z
        cp T_LIST
        ret z
        cp T_TUP
        ret

op_div: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,dv_s
        pop de
        push de : push af
        push hl : push af
        ld a,h : or l
        j z,dv_0
        push bc
        ld a,h : xor d : push af
        bit 7,h : call nz,neghl
        bit 7,d : call nz,negde
        call udiv
        pop af
        j m,dv_1
        ld a,d : rlca
        j c,dv_big1             ; -32768 // -1
        j dv_2
dv_1:   call negde              ; below 0, and down if there is something left
        ld a,h : or l
        j z,dv_2
        dec de
dv_2:   pop bc
dv_3:   pop hl : pop hl : pop hl : pop hl
        push de : xor a : push af
        jp next
dv_big1: pop bc
        j dv_big
dv_s:   ld ix,dv_big
        jp repush
dv_big: call enter
        jp bigdiv
dv_0:   ld (vsp),sp
        ld hl,e_zero
        jp error

op_mod: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,md_s
        pop de
        push de : push af
        push hl : push af
        ld a,h : or l
        j z,dv_0
        push bc
        ld a,h : xor d : push af
        push hl
        bit 7,h : call nz,neghl
        push hl
        bit 7,d : call nz,negde
        call udiv
        pop de                  ; the second one, without sign
        pop bc
        ld a,h : or l
        j z,md_1
        pop af : push af
        j p,md_2
        ex de,hl
        or a : sbc hl,de
md_2:   bit 7,b                 ; the answer has the sign of the second one
        call nz,neghl
md_1:   pop af
        ex de,hl
        j dv_2
md_s:   ld ix,md_big
        jp repush
md_big: call enter
        jp bigmod

; --------------------------------------------------------------------- bits
; Only for numbers of 16 bits. DE, HL = the two values; the stack stays.
ints:   ld (vsp),sp
        ld hl,(vsp) : inc hl : inc hl : inc hl
        ld a,(hl)
        call in16
        ld a,4 : rst 28h
        ld a,(hl)
        call in16
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        ld hl,(vsp) : inc hl : inc hl : inc hl : inc hl
        rst 10h
        ret
in16:   cp T_BOOL+1
        ret c
        cp T_BIG
        ld hl,e_big
        j z,in_1
        ld hl,e_type
in_1:   ld de,(vsp)
        jp error

op_and: call ints
        ld a,h : and d : ld h,a
        ld a,l : and e : ld l,a
        j bits
op_or:  call ints
        ld a,h : or d : ld h,a
        ld a,l : or e : ld l,a
        j bits
op_xor: call ints
        ld a,h : xor d : ld h,a
        ld a,l : xor e : ld l,a
bits:   pop af : pop de : ld d,a
        pop af : pop ix
        and d                   ; two booleans give a boolean
        push hl : push af
        jp next
op_bitnot: pop af : pop hl
        or a
        j nz,bn_1
        ld a,h : cpl : ld h,a
        ld a,l : cpl : ld l,a
        xor a : push hl : push af
        jp next
bn_1:   ld de,-1 : push de      ; not 16 bits: -1 - x is the same
        ld e,a : xor a : push af
        push hl
        ld a,e : push af
        cp T_FLT
        jp nz,op_sub
bn_2:   ld (vsp),sp
        ld hl,e_type
        jp error

op_shl: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,sl_s
        pop de
        push de : push af
        push hl : push af
        bit 7,h
        j nz,sh_neg
        ld a,h : or a
        j nz,sl_x
        ld a,l : cp 16
        j nc,sl_x
        ex de,hl
        or a
        j z,aw_2
aw_1:   ld d,a
        ld a,h : add a,a : xor h
        j m,sl_x
        ld a,d
        add hl,hl
        dec a
        j nz,aw_1
aw_2:   ex de,hl
        jp dv_3
sl_s:   ld ix,sl_x
        jp repush
sl_x:   ld hl,s_shl
        j call2
op_shr: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,sr_s
        pop de
        push de : push af
        push hl : push af
        bit 7,h
        j nz,sh_neg
        ld a,h : or a
        j nz,sr_1
        ld a,l : cp 16
        j c,sr_2
sr_1:   ld a,15
sr_2:   or a
        jp z,dv_3
sr_3:   sra d : rr e
        dec a
        j nz,sr_3
        jp dv_3
sr_s:   ld ix,sr_x
        jp repush
sr_x:   ld hl,s_shr
        j call2
sh_neg: ld (vsp),sp
        ld hl,e_neg
        jp error

op_pow:                         ; is one of them a fraction? or the second below 0?
        ld hl,1 : add hl,sp
        ld a,(hl) : cp T_FLT
        j z,pw_f
        or a
        j nz,pw_i
        inc hl : inc hl : bit 7,(hl) : dec hl : dec hl
        j nz,pw_f
pw_i:   ld a,4 : rst 28h
        ld a,(hl) : cp T_FLT
        j z,pw_f
        ld hl,s_pow
; Calls function HL of script.asm with the two values on the stack.
call2:  ld (tmp3),hl
        pop af : pop hl : ld (nbuf),a : ld (nbuf+1),hl
        pop af : pop hl
        ld de,(tmp3)
        push de
        ld e,a : ld a,T_SCR : push af
        ld a,e : push hl : push af
        ld hl,(nbuf+1) : ld a,(nbuf) : push hl : push af
        xor a : ld (mcall),a
        ld a,2
        jp cl_n
pw_f:   call enter
        jp fpow

; ------------------------------------------------------------- comparisons
op_not: pop af : pop hl
        call truth
        ld a,1
        j z,setb
        xor a
; A, 0 or 1, as a value. If an O_JF comes next, it is done here.
setb:   ld e,a
        ld a,(bc) : cp O_JF
        ld a,e
        jp nz,pushb
        inc bc
        or a
        jp z,op_jmp
        jp skip2
setb2:  ld hl,8 : add hl,sp : ld sp,hl ; the same instead of two values
        j setb

op_is:  call ident
        j setb
op_isnot: call ident
        xor 1
        j setb
ident:  pop ix                  ; A = 1: exactly the same value
        pop af : pop hl : ld d,a
        pop af : cp d
        pop de
        j nz,id_1
        rst 20h
        j nz,id_1
        ld a,1
        jp (ix)
id_1:   xor a
        jp (ix)

op_eq:  pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,eq_1
        pop de : sbc hl,de
        j nz,setb
        inc a
        j setb
eq_1:   ld ix,eq_2
        jp repush
eq_2:   call equal
        j setb2
op_ne:  pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,ne_1
        pop de : sbc hl,de
        j z,setb
        inc a
        j setb
ne_1:   ld ix,ne_2
        jp repush
ne_2:   call equal
        xor 1
        j setb2

equal:  ld (ip),bc              ; A = 1: the two values are equal
        ld hl,2 : add hl,sp
        ld (vsp),hl
        ld a,1 : ld (eqm),a
        call cmp2
        ld bc,(ip)
        rrca : and 1
        ret
cmp2:   ld hl,(vsp) : inc hl : ld (pb),hl ; compares the two values at vsp
        ld a,4 : rst 28h : ld (pa),hl
        jp cmp

op_lt:  pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,lt_1
        pop de : ex de,hl
lt_0:   call scmp
yesno:  ld a,0
        j nc,setb
        inc a
        j setb
lt_1:   ld ix,lt_2
        jp repush
lt_2:   ld a,1
        j order
op_gt:  pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,gt_1
        pop de
        j lt_0
gt_1:   ld ix,gt_2
        jp repush
gt_2:   ld a,4
        j order
op_le:  pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,le_1
        pop de
le_0:   call scmp
        ld a,0
        j c,setb
        inc a
        j setb
le_1:   ld ix,le_2
        jp repush
le_2:   ld a,3
        j order
op_ge:  pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,ge_1
        pop de : ex de,hl
        j le_0
ge_1:   ld ix,ge_2
        jp repush
ge_2:   ld a,6
order:  call enter              ; A: the answers that are right: 1, 2, 4 of cmp
        push af
        xor a : ld (eqm),a
        call cmp2
        pop de
        ld bc,(ip)
        and d
        jp z,setb2
        ld a,1
        jp setb2

op_str: call enter              ; the string of a value
        ld hl,(vsp) : inc hl
        call tostr
        jp one1
op_self: ld hl,(fp)             ; of a method in bytecode: what it belongs to
        ld de,4 : add hl,de
        rst 18h
        jp push
wide:   call arg                ; DE = value A, 0 to 65535
        ld a,(hl) : cp T_BIG
        j nz,wd_1
        inc hl : rst 10h
        ld a,(hl) : cp HEAD+3
        jp nz,or_bad
        ld a,HEAD : rst 28h
        ld a,(hl) : or a
        jp nz,or_bad
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        ret
wd_1:   call in16
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        ret

