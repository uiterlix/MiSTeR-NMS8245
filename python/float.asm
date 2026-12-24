; Fractions: what Python does with them. See msxlib/float.asm.

; fx = the number at HL.
tofloat: ld a,(hl) : inc hl
        cp T_FLT
        j z,tf_flt
        cp T_BIG
        j z,tf_big
        rst 10h
        ld a,h : or l
        j z,tf_zero
        ld (DAC+2),hl
        ld a,2 : ld (VALTYP),a
        ld ix,303Ah : call math
        ld hl,DAC : ld de,fx
        j copy8
tf_flt: rst 10h
        ld a,HEAD : rst 28h
        ld de,fx
        j copy8
tf_big: rst 10h
        ld a,HEAD : push hl : rst 28h
        ld a,(hl) : ld (neg),a
        pop hl
        ld de,(hp) : call bigtext
        ld hl,e_mem
        jp c,error
        ex de,hl : ld hl,(sptr) : ld a,(hl) : cp '0'
        j nz,tf_b1
        inc hl
tf_b1:  ld (fexp),bc            ; the first 15 digits
        ld de,ftxt : ld a,15
        ld (fcnt),a
tf_b2:  ld a,b : or c
        ld a,0
        j z,tf_b3
        ld a,(hl) : inc hl : dec bc
        sub '0'
tf_b3:  ld (de),a : inc de
        ld a,(fcnt) : dec a : ld (fcnt),a
        j nz,tf_b2
        jp pack

fl_big: ld hl,e_big
        jp error
; A, HL = the value at HL as a fraction: float().
float:  ld a,(hl) : cp T_STR
        j z,flo_1
        call isnum
        j c,flo_2
        j z,flo_2
        ld hl,e_type
        jp error
flo_2:   call tofloat
        j mkfx
flo_1:   call haystack
        call trim
        call sign
        scf
        call nz,parse
        ld hl,e_lit
        j nc,mkfx
        jp error

calc:   call math               ; routine IX, and what may be wrong
        ret nc
        ld hl,e_zero
        cp 11
        jp z,error
        ld hl,e_big
        cp 6
        jp z,error
        ld hl,e_math
        jp error
nozero: ld a,(fy) : or a        ; the second one may not be 0
        ret nz
        ld hl,e_zero
        jp error

fadd:   call operands
        ld ix,269Ah
        j fa_1
fsub:   call operands
        ld ix,268Ch
        j fa_1
fmul:   call operands
        ld ix,27E6h
        j fa_1
op_fdiv: call enter
        ld ix,fdi_1
        call bigs
fdi_1:   call operands
        call nozero
        ld ix,289Fh
fa_1:   call calc
fa_2:   call mkflt
        jp two1
fdiv:   call operands
        call nozero
        call floordiv
        j fa_2
floordiv: ld ix,289Fh : call calc
        ld ix,30CFh             ; INT
        jp calc
fpow:   ld ix,fp_1
        call bigs
fp_1:   call power
        jp fa_2
fp_z:   ld hl,e_zero
        jp error
fmod:   call operands           ; a - floor(a / b) * b
        call nozero
        call floordiv
        ld hl,fy : ld de,ARG : call copy8
        ld ix,27E6h : call calc
        ld hl,DAC : ld de,ARG : call copy8
        ld hl,fx : ld de,DAC : call copy8
        ld ix,268Ch
        j fa_1
outflt: ld a,HEAD : rst 28h     ; the fraction HL, as Python shows it
        ld de,fx : call copy8
        ld a,(fx) : or a
        j z,ou_zero
        ld a,'-' : call m,outc
        call unpack
        ld e,a                  ; so many digits before the point
        ld hl,ftxt+15 : ld d,15
ou_a:   dec hl : dec d
        ld a,(hl) : or a
        j z,ou_a                ; D digits, without zeros behind
        ld hl,ftxt+1
        ld a,e : add a,3
        cp 20                   ; -3 .. 16
        j nc,ou_exp
        ld a,e : dec a
        j m,ou_small
ou_b:   call ou_dig             ; before the point
        dec e
        j nz,ou_b
        ld a,'.' : call outc
        ld a,d : dec a
        j p,ou_c
        ld a,'0'
        jp outc
ou_c:   call ou_dig             ; and behind it
        ld a,d : dec a
        j p,ou_c
        ret
ou_small: ld a,'0' : call outc
        ld a,'.' : call outc
ou_d:   ld a,e : or a
        j z,ou_c
        ld a,'0' : call outc
        inc e
        j ou_d
ou_dig: dec d                   ; the next digit, or 0
        ld a,0
        j m,ou_e
        ld a,(hl) : inc hl
        j ou_f
ou_e:   inc d
ou_f:   add a,'0'
        jp outc
ou_exp: call ou_dig             ; 1.5e+20
        ld a,d : or a
        j z,ou_g
        ld a,'.' : call outc
        push de : call ou_c : pop de
ou_g:   ld a,'e' : call outc
        dec e
        ld a,'+'
        bit 7,e
        j z,ou_h
        xor a : sub e : ld e,a
        ld a,'-'
ou_h:   call outc
        ld a,e : ld b,'0'-1
ou_i:   inc b : sub 10
        j nc,ou_i
        add a,'0'+10 : ld c,a
        ld a,b : call outc
        ld a,c
        jp outc
ou_zero: ld hl,t_zero
        jp outs
t_zero: db "0.0",0

; int() of a fraction: without what is behind the point.
fint:   call tofloat
        ld hl,fi_1
fi_0:   call build
        push hl
        call body1
        ld (ent),hl : ld (rlen),bc
        pop hl
        call sign
        ld (sptr),hl : ld (slen),bc
        jp decimal
fi_1:   xor a : ld (fprec),a
        inc a
        j of_cut

; round(x), round(x, n)
        db 12h
n_round: call arg1
        ld a,(hl) : call isnum
        j c,rou_a
        j nz,ro_bad
rou_a:   ld a,(hl) : cp T_FLT
        j nz,ro_int
        call tofloat
        ld a,(argc) : cp 2
        j z,rou_c
        ld hl,ro_d
        j fi_0
rou_c:   call nr_arg
        ld a,e : cp 100
        jp nc,or_bad
        ld (fprec),a
        ld hl,outfix : call build
        call body1
        ld (ent),hl : ld (rlen),bc
        call sign
        call parse
        jp mkfx
ro_d:   xor a : ld (fprec),a
        jp outfix
ro_int: cp T_BOOL
        rst 18h
        ret nz
        xor a
        ret
ro_bad: ld hl,e_type
        jp error

; ------------------------------------------------------------------- functions
        db 11h
n_sqrt: call arg1
        ld a,(hl) : call isnum
        j c,sq_2
        jp nz,ro_bad
sq_2:   call tofloat
        call root
        jp mkflt
        db 11h
n_sin:  ld ix,29ACh
        j fn_1
        db 11h
n_cos:  ld ix,2993h
        j fn_1
        db 11h
n_tan:  ld ix,29FBh
        j fn_1
        db 11h
n_atan: ld ix,2A14h
        j fn_1
        db 11h
n_exp:  ld ix,2B4Ah
        j fn_1
        db 11h
n_log:  ld ix,2A72h
fn_1:   push ix
        call arg1
        ld a,(hl) : call isnum
        j c,fn_2
        j nz,ro_bad
fn_2:   call tofloat
        ld hl,fx : ld de,DAC : call copy8
        ld a,8 : ld (VALTYP),a
        pop ix
        call calc
        jp mkflt

        db 00h
n_random: ld hl,one : ld de,DAC : call copy8
        ld a,8 : ld (VALTYP),a
        ld ix,2BDFh
        call calc
        jp mkflt
        db 22h
n_randint: ld a,1 : call nr_arg : ld (rfrom),de
        ld a,2 : call nr_arg
        ex de,hl
        ld de,(rfrom) : call scmp
        j c,ri_bad
        or a : sbc hl,de
        inc hl
        push hl
        call rnd16
        ex de,hl
        pop hl
        ld a,h : or l
        j z,ri_2
        call udiv
        j ri_3
ri_2:   ex de,hl
ri_3:   ld de,(rfrom) : add hl,de
        xor a
        ret
ri_bad: ld hl,e_empty
        jp error
