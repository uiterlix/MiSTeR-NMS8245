; Fractions, for Python and JavaScript, with the calculating part of the MSX's own
; ROM (Math-Pack): 14 digits. The eight bytes are a sign and an exponent of ten,
; 40h is 0, then the digits, two in a byte, behind the point; the first digit is
; not 0. All bytes of the number 0 are 0.
VALTYP  equ 0F663h
DAC     equ 0F7F6h
ARG     equ 0F847h
RNDX    equ 0F857h

copy8:  ld bc,8
        ldir
        ret

tf_zero: ld hl,fx : ld b,8
tf_z1:  ld (hl),0 : inc hl : djnz tf_z1
        ret

; fx = the number of which the first 15 digits are at ftxt, one in a byte; the
; first is not 0, the last one says how to round. fexp: how many are before the
; point; neg: below 0.
pack:   ld hl,ftxt : ld de,fx+1
        ld b,7
pk_1:   ld a,(hl) : inc hl
        rlca : rlca : rlca : rlca
        or (hl) : inc hl
        ld (de),a : inc de
        djnz pk_1
        ld a,(hl) : cp 5
        ccf
        j nc,pk_3
        ld b,7
pk_2:   dec de
        ld a,(de) : adc a,0 : daa : ld (de),a
        djnz pk_2
        j nc,pk_3
        ld a,10h : ld (fx+1),a  ; 9.99.. has become 10
        ld hl,(fexp) : inc hl : ld (fexp),hl
pk_3:   ld hl,(fexp) : ld de,64 : add hl,de
        bit 7,h
        j nz,tf_zero            ; too small
        ld a,h : or l
        j z,tf_zero
        ld a,h : or a
        ld a,l
        j nz,fl_big
        cp 128
        j nc,fl_big
        ld hl,neg
        bit 0,(hl)
        j z,pk_4
        or 80h
pk_4:   ld (fx),a
        ret
        var fexp, 2
        var fcnt, 1

; fx = the BC characters at HL as a number; the sign is in neg. C = 1: it is not one.
parse:  ld de,ftxt
        push hl
        ld l,e : ld h,d
        ld a,16
pa_0:   ld (hl),0 : inc hl : dec a
        j nz,pa_0
        ld (fexp),a : ld (fexp+1),a
        ld (fcnt),a             ; bit 0: a digit, 1: the point
        pop hl
pa_1:   ld a,b : or c
        j z,pa_end
        ld a,(hl) : inc hl : dec bc
        cp '.'
        j z,pa_pt
        call isdigit
        j c,pa_exp
        sub '0'
        push hl
        ld hl,fcnt : set 0,(hl)
        push de
        ld de,ftxt
        pop hl : push hl
        or a : sbc hl,de        ; how many there are already
        pop de
        j nz,pa_2
        or a                    ; a 0 in front
        j nz,pa_2
        ld hl,(fexp)
        ld a,(fcnt) : bit 1,a
        j z,pa_3
        dec hl
        j pa_3
pa_2:   push af
        ld a,l : cp 15
        j nc,pa_4
        pop af : push af
        ld (de),a : inc de
pa_4:   pop af
        ld hl,(fexp)
        ld a,(fcnt) : bit 1,a
        j nz,pa_3
        inc hl
pa_3:   ld (fexp),hl
        pop hl
        j pa_1
pa_pt:  ld a,(fcnt) : bit 1,a
        j nz,pa_bad
        or 2 : ld (fcnt),a
        j pa_1
pa_exp: or 20h : cp 'e'
        j nz,pa_bad
        ld a,b : or c
        j z,pa_bad
        push de
        ld e,0
        ld a,(hl) : cp '+'
        j z,pa_e1
        cp '-'
        j nz,pa_e2
        inc e
pa_e1:  inc hl : dec bc
        ld a,b : or c
        j z,pa_b2
pa_e2:  ld d,0
pa_e3:  ld a,(hl) : inc hl : dec bc
        call isdigit
        j c,pa_b2
        sub '0'
        push af
        ld a,d : cp 20
        j c,pa_e4
        ld d,19
pa_e4:  ld a,d : add a,a : add a,a : add a,d : add a,a : ld d,a
        pop af : add a,d : ld d,a
        ld a,b : or c
        j nz,pa_e3
        ld a,e : ld e,d : ld d,b
        ld hl,(fexp)
        or a
        j z,pa_e5
        sbc hl,de
        j pa_e6
pa_e5:  add hl,de
pa_e6:  ld (fexp),hl
        pop de
pa_end: ld a,(fcnt) : rrca
        j nc,pa_bad             ; no digits at all
        ld hl,ftxt : ld a,(hl) : or a
        j z,pa_z
        call pack
        or a : ret
pa_z:   call tf_zero
        or a : ret
pa_b2:  pop de
pa_bad: scf : ret

; A, HL = fx, or what is in DAC, as a value.
mkfx:   ld hl,fx : ld de,DAC : call copy8
mkflt:  xor a : ld (akind),a
        ld hl,HEAD+8 : call alloc
        push hl
        ld a,HEAD : rst 28h : ex de,hl
        ld hl,DAC
        ld a,(hl) : and 7Fh
        j nz,mf_1
        ld (hl),a : push hl     ; 0 is 0 all over
        ld b,7
mf_2:   inc hl : ld (hl),a : djnz mf_2
        pop hl
mf_1:   call copy8
        pop hl
        ld a,T_FLT
        ret
; The two values at pa and pb to DAC and ARG.
operands: ld hl,(pb) : call tofloat
        ld hl,fx : ld de,fy : call copy8
        ld hl,(pa) : call tofloat
        ld hl,fx : ld de,DAC : call copy8
        ld hl,fy : ld de,ARG
        call copy8
        ld a,8 : ld (VALTYP),a
        ret
; DAC = the number at pa ** the one at pb. On to fp_z if it is 0 ** -1.
power:  ld hl,(pb) : call tofloat
        call whole
        j nz,fp_7
        ld (fpn),hl
        ld a,(neg) : push af    ; tofloat uses it
        ld hl,(pa) : call tofloat
        pop af
fp_8:   or a
        j z,fp_3
        ld a,(fx) : or a        ; x ** -n = (1 / x) ** n
        j z,fp_z
        ld hl,fx : ld de,ARG : call copy8
        call dac1
        ld ix,289Fh : call calc
        ld hl,DAC : ld de,fx : call copy8
fp_3:   ld hl,one : ld de,fy : call copy8
fp_4:   ld hl,(fpn) : srl h : rr l : ld (fpn),hl ; fy times fx ** fpn
        j nc,fp_5
        ld de,fy : call timesx
fp_5:   ld hl,(fpn) : ld a,h : or l
        j z,fp_6
        ld de,fx : call timesx
        j fp_4
fp_6:   ld hl,fy : ld de,DAC
        jp copy8
fp_7:   ld hl,fx : ld de,DAC : call copy8 ; x ** 1.5 = sqrt(x) ** 3
        ld hl,fx : ld de,ARG : call copy8
        ld a,8 : ld (VALTYP),a
        ld ix,269Ah : call calc
        ld hl,DAC : ld de,fx : call copy8
        call whole
        j nz,fp_2
        ld a,(neg) : push af
        push hl
        ld hl,(pa) : call tofloat
        call root
        ld hl,DAC : ld de,fx : call copy8
        pop hl : ld (fpn),hl
        pop af
        j fp_8
fp_2:   call operands
        ld ix,37D7h
        jp calc
timesx: push de                 ; the number at DE times fx
        ex de,hl : ld de,DAC : call copy8
        ld hl,fx : ld de,ARG : call copy8
        ld a,8 : ld (VALTYP),a
        ld ix,27E6h : call calc
        pop de
        ld hl,DAC
        jp copy8
dac1:   ld a,8 : ld (VALTYP),a
        ld hl,one : ld de,DAC
        jp copy8
        var fpn, 2

; Z = 1: fx is a whole number of at most 4 digits: HL, and its sign in neg.
whole:  ld a,(fx) : rlca : and 1 : ld (neg),a
        call unpack
        ld hl,0
        j z,wh_3
        cp 5
        j nc,wh_no              ; also below 1
        ld b,a : ld c,14
        ld de,ftxt+1
wh_1:   ld a,b : or a
        j z,wh_2
        dec b
        push de
        ld e,l : ld d,h : add hl,hl : add hl,hl : add hl,de : add hl,hl
        pop de
        ld a,(de) : rst 28h
        j wh_4
wh_2:   ld a,(de) : or a
        ret nz
wh_4:   inc de
        dec c
        j nz,wh_1
        ret
wh_3:   ld a,h : or l
        ret
wh_no:  or 1
        ret

; For cmp: at least one of the two is a fraction.
fcmp:   ld hl,(pb) : call tofloat
        ld hl,fx : ld de,fy : call copy8
        ld hl,(pa) : call tofloat
        ld hl,fx : ld de,fy
        ld a,(de) : xor (hl)
        j m,fc_3                ; different signs
        ld b,8
fc_1:   ld a,(de) : cp (hl)
        j nz,fc_2
        inc hl : inc de : djnz fc_1
        ld a,2
        ret
fc_2:   ld a,(fx) : rla         ; C = 1: below 0
        ld a,(de)
        j c,fc_4
        cp (hl)                 ; pb against pa
        j c,fc_gt
fc_lt:  ld a,1
        ret
fc_4:   cp (hl)
        j c,fc_lt
fc_gt:  ld a,4
        ret
fc_3:   ld a,(fx) : rla
        j c,fc_lt
        j fc_gt

; ------------------------------------------------------------------ as text
; fd0.. = 0, then the 14 digits of fx, one in a byte.
unpack: ld de,ftxt : xor a : ld (de),a : inc de
        ld hl,fx+1 : ld b,7
unp_1:   ld a,(hl) : rrca : rrca : rrca : rrca : and 15
        ld (de),a : inc de
        ld a,(hl) : and 15
        ld (de),a : inc de
        inc hl
        djnz unp_1
        ld a,(fx) : and 7Fh     ; Z = 1: it is 0
        ret z
        sub 64
        ld b,a : or 1 : ld a,b
        ret

; fx with fprec decimals. fcut = 1: what is behind them is left out, else it is
; rounded; a half goes to the even digit, or for 2 up.
outfix: xor a
of_cut: ld (fcut),a
        call unpack
        ld (fexp),a
        ld b,a
        bit 7,b
        j nz,ox_a
        cp 14
        j nc,ox_4
ox_a:   ld a,(fprec) : add a,b  ; so many digits count
        j m,ox_none
        cp 14
        j nc,ox_4
        ld e,a : ld d,0
        ld hl,ftxt+1 : add hl,de ; the first one that does not
        push hl
        ld a,(fcut) : dec a
        j z,ox_3
        ld a,(hl) : cp 5
        j c,ox_3
        j nz,ox_2
        ld a,13 : sub e : ld b,a ; just a half?
        j z,ox_1
        push hl
        xor a
ox_0:   inc hl : or (hl) : djnz ox_0
        pop hl
        j nz,ox_2
ox_1:   ld a,(fcut) : or a
        j nz,ox_2
        dec hl : ld a,(hl) : inc hl
        rrca
        j nc,ox_3
ox_2:   dec hl
        ld a,(hl) : inc a : ld (hl),a
        cp 10
        j c,ox_3
        ld (hl),0
        j ox_2
ox_3:   pop hl                  ; zeros from there on
        ld a,14 : sub e
        ld b,a
ox_5:   ld (hl),0 : inc hl : djnz ox_5
        j ox_4
ox_none: ld hl,ftxt : ld b,15
ox_6:   ld (hl),0 : inc hl : djnz ox_6
        xor a : ld (fexp),a
ox_4:   ld a,(fx) : rlca
        j nc,ox_7
        ld hl,ftxt : ld b,15    ; no -0 when it is cut
        xor a
ox_8:   or (hl) : inc hl : djnz ox_8
        ld b,a
        ld a,(fcut) : xor 1 : or b
        ld a,'-'
        call nz,outc
ox_7:   ld a,(fexp) : ld e,a    ; the digits start with ftxt+0, one more
        inc e
        ld hl,ftxt
        ld d,15
        ld a,e : dec a
        j m,ox_10
        j z,ox_9
        ld a,(hl) : or a        ; a 0 in front only if it is the only one
        j nz,ox_9
        inc hl : dec d : dec e
ox_9:   call ox_dig
        dec e
        j nz,ox_9
        j ox_11
ox_10:  ld a,'0' : call outc    ; 0.00...
ox_11:  ld a,(fprec) : or a
        ret z
        ld c,a
        ld a,'.' : call outc
ox_12:  ld a,e : or a
        j z,ox_13
        inc e                   ; zeros behind the point first
        ld a,'0' : call outc
        j ox_14
ox_13:  call ox_dig
ox_14:  dec c
        j nz,ox_12
        ret
ox_dig: ld a,d : or a
        j z,ox_15
        dec d
        ld a,(hl) : inc hl
ox_15:  add a,'0'
        jp outc
        var fcut, 1

root:   ld hl,fx : ld de,DAC : call copy8 ; DAC = the square root of fx
        ld a,8 : ld (VALTYP),a
        ld ix,2AFFh : call calc
        ld a,(DAC) : or a
        ret z
        ld hl,DAC : ld de,fy : call copy8
        ld hl,fx : ld de,DAC : call copy8 ; its last digit: (y + x / y) / 2
        ld ix,289Fh : call sq_1
        ld ix,269Ah : call sq_1
        ld hl,half : ld de,fy : call copy8
        ld ix,27E6h
sq_1:   push ix
        ld hl,fy : ld de,ARG : call copy8
        pop ix
        jp calc
one:    db 41h,10h,0,0,0,0,0,0
half:   db 40h,50h,0,0,0,0,0,0

; HL = a random number, not 0.
rnd16:  ld hl,(seed) : ld de,(JIFFY)
        ld a,h : or l
        j nz,ri_1
        ex de,hl
        ld a,h : or l
        j nz,ri_1
        inc hl
ri_1:   ld a,h : rra : ld a,l : rra : xor h : ld h,a ; xorshift: 7, 9, 8
        ld a,l : rra : ld a,h : rra : xor l : ld l,a
        xor h : ld h,a
        ld (seed),hl
        ret
        var seed, 2
