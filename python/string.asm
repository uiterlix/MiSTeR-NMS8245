; What strings can do. See array.asm for how a routine is called. The routines
; that build calls may be called twice.

strarg: call arg                ; HL = where value A is, which must be a string
strchk: ld a,(hl) : cp T_STR
        ret z
        ld hl,e_str
        jp error
needle: call body               ; the string at HL is what sfind looks for
        ld (nptr),hl : ld (need),bc
        ret
haystack: call body             ; and the string at HL where it looks
        ld (ent),hl : ld (rlen),bc
        ret
selfstr: call self
        ld hl,(oslot)
        j haystack
both:   ld a,1                  ; value 1 in this string
        call strarg
        call needle
        j selfstr

; HL = where it is, from rfrom on, or C = 1. rfrom is the same.
sfind:  ld hl,(rfrom) : ld de,(need)
        add hl,de
        ret c
        ex de,hl
        ld hl,(rlen) : or a : sbc hl,de
        ret c
        inc hl
        ld c,l : ld b,h         ; so many places
        ld hl,(ent) : ld de,(rfrom) : add hl,de
sf_1:   push bc : push hl
        ld bc,(need) : ld de,(nptr)
sf_2:   ld a,b : or c
        j z,sf_yes
        ld a,(de) : cp (hl)
        j nz,sf_3
        inc hl : inc de : dec bc
        j sf_2
sf_3:   pop hl : pop bc
        inc hl
        dec bc : ld a,b : or c
        j nz,sf_1
        scf : ret
sf_yes: pop hl : pop bc
        ld de,(ent) : or a : sbc hl,de
        ld (rfrom),hl
        or a : ret

        db 12h
c_index: call c_find            ; not there: that is an error
        bit 7,h
        ret z
        ld hl,e_nosub
        jp error
        db 12h
c_find: ld hl,0 : ld (rfrom),hl
        call selfstr
        ld a,(argc) : cp 2
        j c,cf_1
        call intarg
        call clip
        ld (rfrom),de
cf_1:   call both
        call sfind
        ld a,0
        ret nc
        ld hl,-1
        ret

        db 11h
c_count: call both
        ld hl,0 : ld (rfrom),hl : ld (left),hl
ct_1:   call sfind
        ld hl,(left)
        ld a,0
        ret c
        inc hl : ld (left),hl
        ld hl,(need) : ld a,h : or l
        j nz,ct_2
        inc hl
ct_2:   ld de,(rfrom) : add hl,de : ld (rfrom),hl
        j ct_1

        db 11h
c_starts: call both
        ld hl,0
cw_1:   ld (rfrom),hl           ; is it there?
        ex de,hl
        ld hl,(rlen) : or a : sbc hl,de ; nothing further on
        j c,cw_no
        ld de,(need) : sbc hl,de
        j c,cw_no
        ld hl,(rfrom) : add hl,de : ld (rlen),hl
        call sfind
        j c,cw_no
cw_yes: ld hl,1
        j cw_2
cw_no:  ld hl,0
cw_2:   ld a,T_BOOL
        ret
        db 11h
c_ends: call both
        ld hl,(rlen) : ld de,(need) : or a : sbc hl,de
        j c,cw_no
        j cw_1

        db 00h
c_upper: ld a,'a'
        j ah_1
        db 00h
c_lower: ld a,'A'
ah_1:   ld (qchar),a
        ld hl,ah_2
        jp build
ah_2:   call selfstr
        ld hl,(ent) : ld bc,(rlen)
        ld a,(qchar) : ld d,a
ah_3:   ld a,b : or c
        ret z
        dec bc
        ld a,(hl) : inc hl
        ld e,a
        sub d : cp 26
        ld a,e
        j nc,ah_4
        xor 20h
ah_4:   call outc
        j ah_3

        db 00h
c_digit: ld ix,isdigit
        j cd_a
        db 00h
c_alpha: ld ix,isalpha
        j cd_a
        db 00h
c_space: ld ix,isspace
cd_a:   push ix
        call selfstr
        pop ix
        ld hl,(ent) : ld bc,(rlen)
        ld a,b : or c
        j z,cw_no
cd_b:   ld a,(hl) : inc hl : dec bc
        call jpix
        j c,cw_no
        ld a,b : or c
        j nz,cd_b
        j cw_yes

        db 00h
c_strip: ld a,3
        j cs_0
        db 00h
c_lstrip: ld a,1
        j cs_0
        db 00h
c_rstrip: ld a,2
cs_0:   ld (argi),a
        ld hl,cs_1
        jp build
cs_1:   call selfstr
        call trim0
        ld hl,(ent) : ld bc,(rlen)
        jp outn
trim:   ld a,3                  ; takes space off ent, rlen: argi 1 in front, 2 behind
        ld (argi),a
trim0:  ld hl,(ent) : ld bc,(rlen)
        ld a,(argi) : ld e,a
        rrca
        j nc,cs_4
cs_2:   ld a,b : or c
        j z,cs_x
        ld a,(hl) : call isspace
        j c,cs_4
        inc hl : dec bc
        j cs_2
cs_4:   bit 1,e
        j z,cs_x
        push hl
        add hl,bc
cs_5:   ld a,b : or c
        j z,cs_6
        dec hl
        ld a,(hl) : call isspace
        j c,cs_6
        dec bc
        j cs_5
cs_6:   pop hl
cs_x:   ld (ent),hl : ld (rlen),bc
        ret
isspace: cp ' '                 ; C = 0: A is a space or something like it
        ret z
        cp 9
        ret c
        cp 14
        ccf
        ret

        db 22h
c_replace: ld a,2 : call strarg
        call both
        ld hl,(need) : ld a,h : or l ; '' would be between all characters
        ld hl,e_nosep
        jp z,error
        ld hl,cr_1
        jp build
cr_1:   call both
        ld hl,0 : ld (rfrom),hl
cr_2:   ld hl,(rfrom) : ld (rnum),hl ; from here to where it is
        call sfind
        j c,cr_3
        call cr_out
        ld a,2 : call arg
        call outstr
        ld hl,(rfrom) : ld de,(need) : add hl,de : ld (rfrom),hl
        j cr_2
cr_3:   ld hl,(rlen) : ld (rfrom),hl
cr_out: ld hl,(rfrom) : ld de,(rnum) ; from rnum to rfrom
        or a : sbc hl,de
        ld c,l : ld b,h
        ld hl,(ent) : add hl,de
        jp outn

        db 01h
c_split: ld hl,0 : ld (rfrom),hl
        ld a,(argc) : or a
        j z,cp_sp
        call arg1
        ld a,(hl) : cp T_NONE
        j z,cp_sp
        call both
        ld hl,(need) : ld a,h : or l
        ld hl,e_nosep
        jp z,error
        call newr1
cp_b:   ld hl,(rfrom) : ld (rnum),hl
        call both
        call sfind
        j c,cp_c
        call cp_add
        call both               ; its length again
        ld hl,(rfrom) : ld de,(need) : add hl,de : ld (rfrom),hl
        j cp_b
cp_c:   ld hl,(rlen) : ld (rfrom),hl
        call cp_add
cp_r1:  ld a,(r1) : ld hl,(r1+1)
        ret
cp_add: ld hl,cp_d
        call build
        call setr2
        ld hl,r1 : ld (oslot),hl
        jp append
cp_d:   call selfstr
        j cr_out
cp_sp:  call newr1              ; words
cp_e:   call selfstr
cp_f:   call cp_at
        j nc,cp_r1
        call isspace
        j c,cp_g
        ld hl,(rfrom) : inc hl : ld (rfrom),hl
        j cp_f
cp_g:   ld hl,(rfrom) : ld (rnum),hl
cp_h:   ld hl,(rfrom) : inc hl : ld (rfrom),hl
        call cp_at
        j nc,cp_i
        call isspace
        j c,cp_h
cp_i:   call cp_add
        j cp_e
cp_at:  ld hl,(rfrom) : ld de,(rlen) : rst 20h ; A = that character; C = 0: the end
        ret nc
        ld de,(ent) : add hl,de
        ld a,(hl)
        scf : ret

        db 11h
c_join: call listarg
        ld hl,jn_1
        jp build
jn_1:   ld de,0
jn_2:   ld hl,(jslot) : inc hl : rst 10h
        push hl : push de
        call count
        pop de
        ex de,hl : rst 20h : ex de,hl
        pop hl
        ret nc
        push de
        ld a,d : or e
        j z,jn_3
        push hl : push de
        call self
        ld hl,(oslot) : call outstr
        pop de : pop hl
jn_3:   call elem
        call strchk
        call outstr
        pop de
        inc de
        j jn_2

; Value, how: as an f-string has it: < > ^, 0, width, . and how many decimals,
; d s x f.
op_format: call enter
        ld hl,(vsp) : ld a,5 : rst 28h
        ld a,(hl) : ld (fnum),a ; numbers go to the right
        ld hl,falign : ld b,5
fo_0:   ld (hl),0 : inc hl : djnz fo_0
        ld a,255 : ld (fprec),a
        ld hl,(vsp) : inc hl : call body
        ld b,c
        inc b
fmt_1:   dec b
        j z,fo_9
        ld a,(hl) : inc hl
        cp '<' : j z,fo_al
        cp '>' : j z,fo_al
        cp '^' : j z,fo_al
        cp '.' : j z,fo_pr
        call isdigit
        j c,fo_ty
        sub '0' : ld c,a
        ld a,(fwidth)
        j nz,fmt_2
        or a
        j nz,fmt_2
        inc a : ld (fzero),a
        j fmt_1
fmt_2:   cp 20
        j nc,fo_bad
        call times10 : add a,c : ld (fwidth),a
        j fmt_1
times10: ld e,a : add a,a : add a,a : add a,e : add a,a
        ret
fo_al:  ld (falign),a
        j fmt_1
fo_pr:  xor a : ld (fprec),a
fo_p1:  dec b
        j z,fo_9
        ld a,(hl) : inc hl
        call isdigit
        j c,fo_ty
        sub '0' : ld c,a
        ld a,(fprec) : cp 9
        j nc,fo_bad
        call times10 : add a,c : ld (fprec),a
        j fo_p1
fo_ty:  ld (ftype),a
        dec b
        j z,fo_9
fo_bad: ld hl,e_format
        jp error
fo_9:   ld a,(falign) : or a
        j z,fo_9a
        ld a,(fzero) : or a
        j nz,fo_bad
fo_9a:  ld hl,(vsp) : ld a,5 : rst 28h
        ld a,(ftype) : ld c,a
        cp 's'
        ld a,(hl)
        j nz,fo_11
        cp T_STR
        j nz,fo_bad
        ld c,0
fo_11:  ld b,a
        ld a,(fprec) : inc a
        j z,fo_12               ; decimals: a fraction, or a number as one
        ld a,c : cp 's'+1
        j nc,fo_bad
        ld a,c : or a
        j z,fo_f
        cp 'f'
        j nz,fo_bad
fo_f:   ld a,b : call isnum
        j c,fo_f1
        j nz,fo_bad
fo_f1:  call tofloat            ; fx = the number
        ld hl,outfix
        call build
        j fo_13
fo_12:  ld a,c : or a
        j z,fo_10
        ld a,6 : ld (fprec),a
        ld a,c : cp 'f'
        j z,fo_f
        ld a,b : call isnum
        j c,fo_14
        j nz,fo_bad
        cp T_FLT
        j z,fo_bad
fo_14:  ld a,c : cp 'd'
        j nz,fo_15
        ld a,(hl) : cp T_BOOL   ; a boolean as a number
        j nz,fo_10
        ld (hl),T_INT
        j fo_10
fo_15:  cp 'x'
        j nz,fo_bad
        ld a,(hl) : call in16
        ld (tslot),hl
        ld hl,outhx
        call build
        j fo_13
fo_10:  call tostr
fo_13:  call setr2
        ld hl,fo_20
        call build
        jp two1
fo_20:  ld hl,r2 : call body
        ld a,b : or a
        jp nz,outn
        ld a,(fwidth) : sub c
        jp z,outn
        jp c,outn
        ld e,a                  ; so many to add
        ld a,(falign) : or a
        j nz,fo_21
        ld a,(fnum) : call isnum
        j c,fo_22
        j z,fo_22
        ld a,'<'
fo_21:  cp '<'
        j z,fo_l
        cp '^'
        j z,fo_c
fo_r:   ld a,e : call fo_sp
        jp outn
fo_22:  ld a,(fzero) : or a
        j z,fo_r
        ld a,(hl) : cp '-'      ; -05
        j nz,fo_23
        inc hl : dec bc
        call outc
fo_23:  ld a,e : ld d,'0' : call fo_sp1
        jp outn
fo_l:   push de : call outn : pop de
        ld a,e
fo_sp:  ld d,' '
fo_sp1: or a
        ret z
        push af
        ld a,d : call outc
        pop af
        dec a
        j fo_sp1
fo_c:   ld a,e : srl a
        push de : push af
        call fo_sp
        call outn
        pop bc : pop de
        ld a,e : sub b
        j fo_sp
outhx:  ld hl,(tslot) : inc hl : rst 10h ; the number there, hexadecimal
        bit 7,h
        j z,oh_1
        ld a,'-' : call outc
        call neghl
oh_1:   ld b,4
oh_2:   ld a,h : rlca : rlca : rlca : rlca : and 15 ; without zeros in front
        j nz,oh_3
        ld a,b : dec a
        ld a,0
        j nz,oh_4
oh_3:   ld c,1
        call nibble
        add hl,hl : add hl,hl : add hl,hl : add hl,hl
        dec b
        ret z
        ld a,h : rlca : rlca : rlca : rlca
        j oh_3
oh_4:   add hl,hl : add hl,hl : add hl,hl : add hl,hl
        djnz oh_2
        ret
