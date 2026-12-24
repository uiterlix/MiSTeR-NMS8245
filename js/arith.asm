; Arithmetic, comparisons, bits. Two whole numbers of 16 bits go the short way. For
; everything else both values are made numbers, or strings for +, and the MSX's
; calculating part does it, with fractions; what fits is a whole number again.

scmp:   ld a,h : xor d          ; C = 1: HL is below DE, with their signs
        j m,sc_1
        or a : sbc hl,de : add hl,de
        ret
sc_1:   ld a,h : or 1 : rlca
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
ad_3:   ld a,d : call nonum     ; is one of them a string, an object, a function?
        j nc,ad_str
        ld a,e : call nonum
        j nc,ad_str
ad_big: call enter
        call add2
        j two1
ad_str: call enter
        ld hl,(vsp) : inc hl : call tostrx
        ld a,4 : rst 28h : call tostrx
        ld hl,cat
        call build
        j two1
cat:    ld hl,(vsp) : ld de,5 : add hl,de
        call outstr
        ld hl,(vsp) : inc hl
        jp outstr
nonum:  cp T_FLT                ; C = 0: yes
        scf
        ret z
        cp T_NAT
        ret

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
        call sub2
        j two1
op_neg: pop af : pop de         ; 0 - x
        ld hl,0 : push hl
        ld l,a : xor a : push af
        push de : ld a,l : push af
        j op_sub
op_tonum: call enter
        ld hl,(vsp) : inc hl
        call tonum
        jp nextm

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
        call mul2
        jp two1
mu_s:   ld ix,mu_big
        jp repush

op_div: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,dv_s
        pop de
        push de : push af
        push hl : push af
        ld a,h : or l
        j z,dv_big
        push bc
        ld a,h : xor d : push af
        bit 7,h : call nz,neghl
        bit 7,d : call nz,negde
        call udiv
        pop af : pop bc
        push af
        ld a,h : or l
        j nz,dv_no              ; something is left: a fraction
        pop af
        call m,negde
        ld a,d : xor 80h : or e ; -32768 / -1
        j z,dv_big
dv_3:   pop hl : pop hl : pop hl : pop hl
        push de : xor a : push af
        jp next
dv_no:  pop af
dv_big: call enter
        call div2
        jp two1
dv_s:   ld ix,dv_big
        jp repush

op_mod: pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,md_s
        pop de
        push de : push af
        push hl : push af
        ld a,h : or l
        j z,md_big
        push bc
        ld a,d : push af
        bit 7,h : call nz,neghl
        bit 7,d : call nz,negde
        call udiv
        pop af : pop bc
        rlca                    ; the answer has the sign of the first one
        call c,neghl
        ex de,hl
        j dv_3
md_s:   ld ix,md_big
        jp repush
md_big: call enter
        call mod2
        jp two1
op_pow: call enter
        call pow2
        jp two1

; ------------------------------------------------------------ the longer way
; A, HL = the answer for the two values at vsp.

; pa, pb = where they are, as numbers; B, C what they are: 0 NaN, 1 Infinity,
; 2 -Infinity, 3 another number. Z = 1: 3 both.
nums:   ld hl,(vsp) : inc hl : ld (pb),hl
        call tonum
        ld a,4 : rst 28h : ld (pa),hl
        call tonum
        call class
        ld b,a
        ld hl,(pb) : call class
        ld c,a
        and b : cp 3
        ret
class:  ld a,(hl) : cp T_SPEC
        ld a,3
        ret nz
        inc hl : ld a,(hl) : dec hl
        ret
flip:   or a                    ; the infinity A the other way
        ret z
        cp 3
        ret z
        xor 3
        ret

sub2:   call nums
        ld ix,268Ch
        j z,calcv
        ld a,c : call flip : ld c,a
        j ad_s
add2:   call nums
        ld ix,269Ah
        j z,calcv
ad_s:   ld a,b : or a
        jp z,nan
        ld a,c : or a
        jp z,nan
        cp b                    ; the same infinity
        j z,special
        cp 3
        ld a,b
        j z,special
        cp 3
        ld a,c
        j z,special
        jp nan
special: ld l,a : ld h,0        ; 1 Infinity, 2 -Infinity
        ld a,T_SPEC
        ret

mul2:   call nums
        ld ix,27E6h
        j z,calcs
        ld a,b : or a
        jp z,nan
        ld a,c : or a
        jp z,nan
        ld hl,(pa) : call iszero ; an infinity times 0
        jp z,nan
        ld hl,(pb) : call iszero
        jp z,nan
sgns:   ld hl,(pa) : call below ; an infinity, with the signs of both
        ld b,a
        ld hl,(pb) : call below
        xor b : inc a
        j special
iszero: ld a,(hl) : inc hl : or (hl) : inc hl : or (hl)
        ret
below:  ld a,(hl) : or a        ; A = 1: the number at HL is below 0
        j z,be_1
        cp T_SPEC
        inc hl
        j z,be_2
        rst 10h
        ld a,HEAD : rst 28h
        j be_3
be_1:   inc hl : inc hl
be_3:   ld a,(hl) : rlca : and 1
        ret
be_2:   ld a,(hl) : dec a
        ret

div2:   call nums
        j z,di_1
        ld a,b : or a
        jp z,nan
        ld a,c : or a
        jp z,nan
        cp 3
        j z,sgns                ; an infinity / a number
        ld a,b : cp 3
        jp nz,nan
        xor a : ld h,a : ld l,a ; a number / an infinity
        ret
di_1:   ld hl,(pb) : call iszero
        ld ix,289Fh
        j nz,calcs
        ld hl,(pa) : call iszero
        jp z,nan
        j sgns

mod2:   call nums
        j z,mo_1
        ld a,b : cp 3
        jp nz,nan
        ld a,c : or a
        jp z,nan
mo_x:   ld hl,(pa)              ; a number % Infinity
        rst 18h
        ret
mo_1:   ld hl,(pb) : call iszero
        jp z,nan
        call operands           ; a - trunc(a / b) * b
        ld ix,289Fh : call math
        j c,mo_x
        ld ix,30BEh : call math
        ld hl,fy : ld de,ARG : call copy8
        ld ix,27E6h : call math
        ld hl,DAC : ld de,ARG : call copy8
        ld hl,fx : ld de,DAC : call copy8
        ld ix,268Ch : call math
        jp fromdac

calcs:  ld hl,(pa) : call below ; the answer has the signs of both
        ld b,a
        ld hl,(pb) : call below
        xor b
        j ca_1
calcv:  ld hl,(pa) : call below ; or that of the first
ca_1:   ld (neg),a
        push ix
        call operands
        pop ix
        call math
        jp nc,fromdac
        cp 6
        jp z,infsign            ; too big
        cp 11
        jp z,infsign
        jp nan

pow2:   call nums
        j nz,pw_s
        ld hl,(pb) : call iszero
        j z,pw_one
        ld hl,(pa) : call iszero
        j nz,pw_1
        ld hl,(pb) : call below ; 0 ** x
        or a
        j nz,pw_inf
pw_0:   xor a : ld h,a : ld l,a
        ret
pw_one: ld hl,1
        xor a
        ret
pw_inf: ld a,1
        jp special
pw_1:   ld hl,power
        call safe
        jp z,fromdac
        cp 6
        j z,pw_2
        cp 11
        jp nz,nan
pw_2:   ld hl,(pa) : call below ; too big: below 0 only for an odd power
        or a
        j z,pw_inf
pw_6:   ld hl,(pb) : call to32
        ld a,l : and 1 : inc a
        jp special
pw_s:   ld a,c : or a
        jp z,nan
        ld hl,(pb) : call iszero
        j z,pw_one
        ld a,b : or a
        jp z,nan
        ld a,c : cp 3
        j nz,pw_3
        ld hl,(pb) : call below ; an infinity ** x
        or a
        j nz,pw_0
        ld a,b : dec a
        j z,pw_inf
        j pw_6
pw_3:   ld hl,(pa) : call class ; x ** an infinity
        cp 3
        j nz,pw_4
        call tofloat
        ld hl,fx : ld a,(hl) : and 7Fh : cp 41h
        j c,pw_5
        j nz,pw_4
        inc hl : ld a,(hl) : sub 10h
        inc hl : or (hl) : inc hl : or (hl) : inc hl : or (hl)
        jp z,nan
pw_4:   ld a,c : dec a          ; it is above 1
        j z,pw_inf
        j pw_0
pw_5:   ld a,c : dec a
        j z,pw_0
        j pw_inf
; Does routine HL. Z = 0: something in it went wrong, A is what the MSX says of
; it. msxlib/float.asm does its sums with calc.
safe:   xor a : ld (powbad),a
        ld (powsp),sp
        call jphl
sf_x:   ld a,(powbad) : or a
        ret
calc:   call math
        ret nc
        ld (powbad),a
fp_z:   ld sp,(powsp)
        j sf_x
        var powbad, 1
        var powsp, 2

; --------------------------------------------------------------------- bits
bitnums: call nums              ; b32 = the second one, DE, HL = the first
        ld hl,(pb) : call to32
        ld (b32),hl : ld (b32+2),de
        ld hl,(pa)
        jp to32
        var b32, 4
op_and: call enter
        call bitnums
        ld a,(b32) : and l : ld l,a
        ld a,(b32+1) : and h : ld h,a
        ld a,(b32+2) : and e : ld e,a
        ld a,(b32+3) : and d : ld d,a
        j bits
op_or:  call enter
        call bitnums
        ld a,(b32) : or l : ld l,a
        ld a,(b32+1) : or h : ld h,a
        ld a,(b32+2) : or e : ld e,a
        ld a,(b32+3) : or d : ld d,a
        j bits
op_xor: call enter
        call bitnums
        ld a,(b32) : xor l : ld l,a
        ld a,(b32+1) : xor h : ld h,a
        ld a,(b32+2) : xor e : ld e,a
        ld a,(b32+3) : xor d : ld d,a
bits:   call from32
        jp two1
op_bitnot: call enter
        ld hl,(vsp) : inc hl
        call tonum
        call to32
        ld a,l : cpl : ld l,a
        ld a,h : cpl : ld h,a
        ld a,e : cpl : ld e,a
        ld a,d : cpl : ld d,a
        call from32
        jp one1
shift:  call bitnums            ; B = how many bits; Z = 1: none
        ld a,(b32) : and 31
        ld b,a
        ret
op_shl: call enter
        call shift
        j z,bits
sl_1:   add hl,hl : rl e : rl d
        djnz sl_1
        j bits
op_shr: call enter
        call shift
        j z,bits
sr_1:   sra d : rr e : rr h : rr l
        djnz sr_1
        j bits
op_ushr: call enter
        call shift
        j z,ur_2
ur_1:   srl d : rr e : rr h : rr l
        djnz ur_1
ur_2:   ld (acc),hl : ld (acc+2),de
        call from32u
        jp two1

; ------------------------------------------------------------- comparisons
; Yes or no, on the stack. If an O_JF comes next, it is done here.
yes:    ld a,(bc) : cp O_JF
        jp nz,op_true
        inc bc
        jp skip2
no:     ld a,(bc) : cp O_JF
        jp nz,op_false
        inc bc
        jp op_jmp
yesno:  ld hl,(vsp) : ld de,8 : add hl,de : ld sp,hl ; A 0: no; instead of two values
        ld bc,(ip)
        or a
        j nz,yes
        j no

op_seq: call enter
        call same
        ld a,1
        j z,yesno
        xor a
        j yesno
op_sne: call enter
        call same
        ld a,0
        j z,yesno
        inc a
        j yesno
op_eq:  call enter
        call equal
        ld a,1
        j z,yesno
        xor a
        j yesno
op_ne:  call enter
        call equal
        ld a,0
        j z,yesno
        inc a
        j yesno

op_lt:  ld a,1
        j co_1
op_gt:  ld a,4
        j co_1
op_le:  ld a,3
        j co_1
op_ge:  ld a,6
co_1:   ld (mask),a             ; the answers that are right: 1 below, 2 equal, 4 above
        pop af : pop hl : ld d,a
        pop af : ld e,a : or d
        j nz,co_2
        pop de
        ex de,hl
        ld a,h : xor d
        j m,co_4                ; different signs
        or a : sbc hl,de
        j z,co_3
        j c,co_6                ; below
co_5:   ld a,(mask) : and 4
        j co_7
co_4:   bit 7,h
        j z,co_5
co_6:   ld a,(mask) : and 1
        j co_7
co_3:   ld a,(mask) : and 2
co_7:   j nz,yes
        j no
co_2:   ld ix,co_8
        jp repush
co_8:   call enter
        call order
        ld hl,mask : and (hl)
        j yesno

; A = 1: the first value is below the second one, 2: they are equal, 4: above, 0:
; none of these.
order:  ld hl,(vsp) : inc hl    ; objects and arrays as text
        ld a,(hl) : cp T_FUN
        call nc,tostrx
        ld a,4 : rst 28h
        ld a,(hl) : cp T_FUN
        call nc,tostrx
        ld a,(hl) : cp T_STR
        j nz,or_1
        ld de,-4 : add hl,de
        cp (hl)
        j nz,or_1
        ld de,4 : add hl,de
        call body : ld (ent),hl : ld (rlen),bc
        ld hl,(vsp) : inc hl : call body
        ex de,hl : ld hl,(ent)  ; HL, rlen the first; DE, BC the second
strcmp: ld a,b : or c
        j z,sc_e
        push hl
        ld hl,(rlen) : ld a,h : or l
        j z,sc_s
        dec hl : ld (rlen),hl
        pop hl
        dec bc
        ld a,(de) : cp (hl)
        inc hl : inc de
        j z,strcmp
        ld a,4
        ret c
        ld a,1
        ret
sc_s:   pop hl                  ; the first one is shorter
        ld a,1
        ret
sc_e:   ld hl,(rlen) : ld a,h : or l
        ld a,2
        ret z
        ld a,4
        ret
or_1:   call nums
or_2:   ld a,b : and c : cp 3   ; pa and pb, of classes B and C
        jp z,fcmp
        ld a,b : or a
        ret z
        ld a,c : or a
        ret z
        call rank : ld c,a      ; -Infinity 0, a number 1, Infinity 2
        ld a,b : call rank
        cp c
        ld a,1
        ret c
        ld a,2
        ret z
        ld a,4
        ret
rank:   xor 3                   ; of class A: 1 to 2, 2 to 0, 3 to 1
        j z,rk_1
        dec a
        ret z
        ld a,2
        ret
rk_1:   inc a
        ret

; Are the values at vsp the same? Z = 1: yes. This is ===.
same:   ld hl,(vsp) : inc hl
        ld e,l : ld d,h
        ld a,4 : rst 28h
same2:  ld a,(de) : cp (hl)     ; the ones at DE and HL
        ret nz
        inc de : inc hl
        cp T_FLT
        j z,sm_flt
        cp T_STR
        j z,sm_str
        cp T_SPEC
        j nz,sm_1
        ld a,(de) : or a        ; NaN
        j z,sm_no
sm_1:   ld a,(de) : cp (hl)
        ret nz
        inc de : inc hl
        ld a,(de) : cp (hl)
        ret
sm_no:  or 1
        ret
sm_flt: rst 10h : ex de,hl : rst 10h
        ld a,HEAD : rst 28h : ex de,hl
        ld a,HEAD : rst 28h
        ld b,8
sm_2:   ld a,(de) : cp (hl)
        ret nz
        inc de : inc hl : djnz sm_2
        ret
sm_str: rst 10h : ex de,hl : rst 10h ; Z = 1: the strings at HL and DE are the same
eqstr:  rst 20h
        ret z
        ld a,(de) : cp (hl)     ; as long?
        ret nz
        ld c,a
        inc de : inc hl
        ld a,(de) : cp (hl)
        ret nz
        ld b,a
        ld a,c : sub HEAD : ld c,a
        j nc,eq_1
        dec b
eq_1:   ld a,HEAD-1 : rst 28h
        ex de,hl
        ld a,HEAD-1 : rst 28h
eq_2:   ld a,b : or c
        ret z
        ld a,(de)
        inc de
        cpi
        j z,eq_2
        ret

equal:  ld hl,(vsp) : inc hl    ; ==, the same way
        ld a,(hl) : ld b,a
        ld a,4 : rst 28h
        ld a,(hl)
        cp b
        j z,same
        call nullish            ; null and undefined equal each other only
        ld a,b
        j z,nullish
        call nullish
        j z,sm_no
        ld a,(hl) : call isfun
        j z,sm_no
        ld a,b : call isfun
        j z,sm_no
        ld a,(hl)
        cp T_OBJ                ; an object and something else: as text
        j c,eq_3
        ld a,b : cp T_OBJ
        j nc,sm_no
        call tostrx
        j equal
eq_3:   ld a,b : cp T_OBJ
        j c,eq_4
        ld hl,(vsp) : inc hl
        call tostrx
        j equal
eq_4:   call nums
        j same
isfun:  cp T_FUN                ; Z = 1: A is the tag of a function
        ret z
        cp T_NAT
        ret z
        cp T_SCR
        ret z
        cp T_MOD
        ret
nullish: cp T_UNDEF
        ret z
        cp T_NULL
        ret
