; Comparing: A = 1, 2 or 4 when the value at pa is below, equal to or above the
; one at pb. With eqm = 1 only equal or not (2 or 4) counts, and any two values
; will do; otherwise values that have no order give an error.
cmp:    ld hl,(pb) : ld b,(hl)
        ld hl,(pa) : ld a,(hl)
        cp b
        j nz,cm_dif
        cp T_NONE
        j c,cm_int
        cp T_STR
        j c,cm_id
        j z,cm_str
        cp T_FLT
        j c,cm_big
        j z,cm_flt
        cp T_DICT
        jp z,cmpdict
        j nc,cm_id
        cp T_LIST
        jp nc,cm_arr
        cp T_RNG
        jp z,cm_rng
cm_id:  inc hl : rst 10h : ex de,hl ; the very same?
        ld hl,(pb) : inc hl : rst 10h
        rst 20h
        j nz,cm_no
        ld a,(eqm) : or a
        j nz,cm_eq
cm_no:  ld a,(eqm) : or a
        ld a,4
        ret nz
        ld hl,e_order
        jp error
cm_dif: call isnum
        j c,cd_n1
        j nz,cm_no
cd_n1:  ld a,b
        call isnum
        j c,cd_n2
        j nz,cm_no
cd_n2:  ld a,T_FLT : cp b
        j z,cm_flt
        cp (hl)
        j z,cm_flt

        ld a,(hl) : or b
        and 80h
        j nz,cm_big
cm_int: inc hl : rst 10h : ex de,hl
        ld hl,(pb) : inc hl : rst 10h
        ex de,hl
        call scmp
        j c,cm_lt
        j z,cm_eq
cm_gt:  ld a,4
        ret
cm_eq:  ld a,2
        ret
cm_lt:  ld a,1
        ret
cm_flt: jp fcmp

cm_big: call loadab
        ld a,(sb) : ld b,a
        ld a,(sa) : cp b
        j c,cm_gt               ; only the second one is below 0
        j nz,cm_lt
        ld a,(nb) : ld b,a
        ld a,(na) : cp b
        j c,cb_lt
        j nz,cb_gt
        ld hl,(xa) : rst 28h    ; from the highest byte down
        ex de,hl
        ld a,b
        ld hl,(xb) : rst 28h
cb_1:   dec hl : dec de
        ld a,(de) : cp (hl)
        j c,cb_lt
        j nz,cb_gt
        djnz cb_1
        j cm_eq
cb_lt:  ld a,(sa) : or a        ; the smaller size: below, or above under 0
        j z,cm_lt
        j cm_gt
cb_gt:  ld a,(sa) : or a
        j nz,cm_lt
        j cm_gt

cm_str: call body               ; HL = its characters, BC = how many
        push hl : push bc
        ld hl,(pb) : call body
        pop de : ex (sp),hl     ; HL, DE the first one, (SP), BC the second
        ld a,(eqm) : or a
        j z,sc_1
        ld a,e : cp c
        j nz,sc_ne
        ld a,d : cp b
        j z,sc_1
sc_ne:  pop hl
        j cm_gt
sc_1:   ex (sp),hl : push hl : pop ix : pop hl
sc_2:   ld a,b : or c
        j z,sc_end
        ld a,d : or e
        j z,cm_lt
        dec de : dec bc
        ld a,(hl) : cp (ix+0)
        j nz,sc_3
        inc hl : inc ix
        j sc_2
sc_3:   j c,cm_lt
        j cm_gt
sc_end: ld a,d : or e
        jp z,cm_eq
        jp cm_gt

body:   inc hl : rst 10h        ; HL = the characters of the string at HL, BC = how many
body1:  ld a,(hl) : sub HEAD : ld c,a : inc hl
        ld a,(hl) : sbc a,0 : ld b,a
        inc hl : inc hl : inc hl : inc hl
        ret

cm_rng: inc hl : rst 10h        ; ranges: the same numbers
        ld a,HEAD : rst 28h : ex de,hl
        ld hl,(pb) : inc hl : rst 10h
        ld a,HEAD : rst 28h
        ld b,6
cr_a:   ld a,(de) : cp (hl)
        jp nz,cm_no
        inc hl : inc de : djnz cr_a
        ld a,(eqm) : or a
        jp z,cm_no
        jp cm_eq

; Lists and tuples: the first elements that differ decide. On the stack: how
; far, the second one, the first one, eqm.
cm_arr: ld a,(eqm) : push af
        inc hl : rst 10h : push hl
        ld hl,(pb) : inc hl : rst 10h : push hl
        ld hl,0 : push hl
        call deep
ca_1:   pop de : pop hl : push hl : push de
        ld a,7 : rst 28h : rst 10h
        ex de,hl : rst 20h      ; HL = how far
        j nc,ca_e2
        ex de,hl
        ld hl,4 : add hl,sp : rst 10h
        ld a,7 : rst 28h : rst 10h
        ex de,hl : rst 20h
        ld a,1
        j nc,ca_end
        call ca_el
        ld a,1 : ld (eqm),a
        call cmp
        cp 2
        j nz,ca_dif
        pop hl : inc hl : push hl
        j ca_1
ca_e2:  ex de,hl                ; the second one ends; the first one too?
        ld hl,4 : add hl,sp : rst 10h
        ld a,7 : rst 28h : rst 10h
        ex de,hl : rst 20h
        ld a,2
        j nc,ca_end
        ld a,4
ca_end: pop hl : pop hl : pop hl
        pop de
        ld e,a : ld a,d : ld (eqm),a
        ld a,e
        ret
ca_dif: ld hl,7 : add hl,sp
        ld a,(hl) : ld (eqm),a
        or a
        ld a,4
        j nz,ca_end
        call ca_el
        call cmp
        j ca_end
ca_el:  ld hl,2 : add hl,sp     ; pa, pb = the elements at that place
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        push hl
        rst 10h
        push de
        call elem
        ld (pb),hl
        pop de : pop hl
        inc hl : inc hl
        rst 10h
        call elem
        ld (pa),hl
        ret

deep:   ld hl,(vsp) : or a : sbc hl,sp ; is there stack left for one more list in a list?
        ld de,MARGIN-150 : rst 20h
        ret c
        ld hl,e_deep
        jp error

; Dictionaries: every key of the first one is in the second one, with the same
; value. On the stack: how far, the second one, the first one.
cmpdict: ld a,(eqm) : or a
        jp z,cm_no
        inc hl : rst 10h : push hl
        ld a,7 : rst 28h : rst 10h : ex de,hl
        ld hl,(pb) : inc hl : rst 10h : push hl
        ld a,7 : rst 28h : rst 10h
        rst 20h
        ld hl,0 : push hl
        j nz,cd_no
        call deep
cd_1:   ld hl,4 : add hl,sp : rst 10h
        ld a,7 : rst 28h : rst 10h
        pop de : push de
        ex de,hl : rst 20h
        j nc,cd_yes
        ex de,hl
        ld hl,4 : add hl,sp : rst 10h
        call elem
        ld (pb),hl
        ld hl,2 : add hl,sp : rst 10h
        call dfind
        j c,cd_no
        inc hl : inc hl : inc hl
        ld (pb),hl
        pop de : push de
        inc de
        ld hl,4 : add hl,sp : rst 10h
        call elem
        ld (pa),hl
        pop hl : inc hl : inc hl : push hl
        call cmp
        cp 2
        j z,cd_1
cd_no:  ld a,4
        j cd_end
cd_yes: ld a,2
cd_end: pop hl : pop hl : pop hl
        ret

; Looks for the key at pb in dictionary HL. C = 0: HL = where it is; its value is
; right behind it.
dfind:  push hl
        ld a,7 : rst 28h : rst 10h
        ld e,l : ld d,h
        add hl,hl : add hl,de : ld c,l : ld b,h
        pop hl
        ld a,5 : rst 28h : rst 10h
        ld a,HEAD : rst 28h
        ld e,l : ld d,h
        add hl,bc
        ex de,hl                ; HL the first one, DE until there
        ld bc,(pb)
        ld a,(bc) : or a        ; a whole number, or a string: the short way
        j z,df_int
        ld a,1 : ld (eqm),a
df_1:   rst 20h
        j nc,df_no
        ld (pa),hl : ld (pb),bc
        push hl : push de : push bc
        call cmp
        pop bc : pop de : pop hl
        cp 2
        j z,df_yes
        ld a,6 : rst 28h
        j df_1
df_yes: ld (pb),bc
        or a : ret
df_no:  ld (pb),bc
        scf : ret
df_int: inc bc                  ; BC = where the word is
df_2:   rst 20h
        j nc,df_n
        ld a,(hl) : or a
        j z,df_3
        dec a
        j z,df_3                ; a boolean is a number too
        cp T_FLT-1
        j z,df_4
        ld a,6 : rst 28h
        j df_2
df_3:   inc hl
        ld a,(bc) : cp (hl)
        inc hl
        j nz,df_5
        inc bc : ld a,(bc) : dec bc
        cp (hl)
        j z,df_y
df_5:   inc hl : inc hl : inc hl : inc hl
        j df_2
df_4:   dec bc                  ; a fraction may be equal to it
        ld a,1 : ld (eqm),a
        j df_1
df_y:   dec hl : dec hl
        dec bc : ld (pb),bc
        or a : ret
df_n:   dec bc : ld (pb),bc
        scf : ret
