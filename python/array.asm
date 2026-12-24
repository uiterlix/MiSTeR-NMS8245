; Lists, tuples and dictionaries. Each has a block with its elements, which is
; replaced by a bigger one when it is full.
;
; oslot, vslot and kslot say where a value is: on the stack or in r1 and so on,
; where gc finds it.

op_list: call enter
        call newarr
        ld a,T_LIST
        jp pushm
op_dict: call enter
        call newarr
        ld a,T_DICT
        jp pushm
op_totup: pop hl
        ld h,T_TUP
        push hl
        jp next
op_tup: ld a,(bc) : inc bc
        ld hl,o_empty
        or a
        j z,tu_0
        call enter
        ld (argi),a
        push af
        call newr1
        pop af
        ld l,a : ld h,0 : ld e,l : ld d,h
        add hl,hl : add hl,de
        ld (need),hl
        call grow
        call theobj : push hl
        ld a,5 : rst 28h : rst 10h
        ld a,HEAD : rst 28h : ex de,hl ; DE: where the elements go
        pop hl
        ld a,7 : rst 28h
        ld a,(argi) : ld (hl),a ; so many
        ld l,a : ld h,0
        add hl,hl : add hl,hl
        ld bc,(vsp) : add hl,bc
        push hl
        dec hl : dec hl : dec hl ; the first one is on top of the others
        ld b,a
tu_1:   push bc
        push hl
        ldi : ldi : ldi
        pop hl : pop bc
        dec hl : dec hl : dec hl : dec hl
        djnz tu_1
        pop hl
        ld sp,hl
        ld hl,(r1+1)
        ld a,T_TUP
        jp pushm
tu_0:   ld a,T_TUP
        jp push

op_append: call enter
        ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        call append
        ld bc,(ip)
        jp op_pop
op_item: call enter             ; dictionary, key, value
        ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,4 : rst 28h : ld (kslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        call dset
        ld a,8
        jp popbm
op_lapp: call slotarg
        call append
        ld bc,(ip)
        jp op_pop
op_lput: call slotarg
        ld a,4 : rst 28h : ld (kslot),hl
        call dset
        ld a,8
        jp popbm
slotarg: ld a,(bc) : inc bc     ; oslot = the variable, vslot = what is on the stack
        ld (ip),bc
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de : ld (oslot),hl
        ld hl,2 : add hl,sp : ld (vsp),hl
        inc hl : ld (vslot),hl
        ret

arradd: call enter              ; list + list, tuple + tuple
        call newr1
        ld hl,(vsp) : ld de,5 : add hl,de : ld (jslot),hl
        call appall
        ld hl,(vsp) : inc hl : ld (jslot),hl
        call appall
likex:  ld hl,(vsp) : ld de,5 : add hl,de ; a list or tuple, as the value below the top one
        ld a,(hl)
        ld hl,(r1+1)
        jp two1

seqmul: ld hl,(vsp) : inc hl : inc hl : rst 10h ; string, list or tuple * number
        ld (rnum),hl
        ld hl,(vsp) : ld de,5 : add hl,de
        ld a,(hl) : cp T_STR
        j z,sm_str
        ld (jslot),hl
        call newr1
sm_a:   ld hl,(rnum)
        bit 7,h
        j nz,likex
        ld a,h : or l
        j z,likex
        dec hl : ld (rnum),hl
        call appall
        ld a,(INTFLG) : or a
        j z,sm_a
        call stopped
        j z,sm_a
        jp dobreak
sm_str: ld hl,sm_b
        call build
        jp two1
sm_b:   ld hl,(rnum) : ld (left),hl ; again if it starts all over
sm_c:   ld hl,(left)
        bit 7,h
        ret nz
        ld a,h : or l
        ret z
        dec hl : ld (left),hl
        ld hl,(vsp) : ld de,5 : add hl,de
        call outstr
        j sm_c

op_iadd: ld hl,5 : add hl,sp    ; list += something changes the list itself
        ld a,(hl) : cp T_LIST
        jp nz,op_add
        call enter
        ld hl,(vsp) : inc hl
        call isarr
        j nz,relist
        ld (jslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        call appall
        ld bc,(ip)
        jp op_pop
isarr:  ld a,(hl) : cp T_LIST   ; Z = 1: the value at HL is a list or tuple
        ret z
        cp T_TUP
        ret
; Makes a list of the value on top, and does this instruction once more. An
; instruction with an operand has its ip behind that already.
relist1: ld hl,(ip) : dec hl : ld (ip),hl
relist: ld bc,(ip) : dec bc
        pop af : pop hl
        ld de,s_list : push de
        ld e,a : ld a,T_SCR : push af
        ld a,e : push hl : push af
        xor a : ld (mcall),a
        inc a
        jp cl_n
; For a routine that needs a list or tuple as its only value: HL = where it is.
listarg: ld hl,(vsp) : inc hl
        call isarr
        j nz,la_1
        ld (jslot),hl
        ret
la_1:   ld sp,(vsp)
        j relist1

op_unpack: ld a,(bc) : inc bc
        call enter
        ld hl,(vsp) : inc hl
        ld d,a
        call isarr
        j nz,relist1
        inc hl : rst 10h
        push hl
        call count
        ld a,h : or a
        j nz,up_bad
        ld a,l : cp d
        j nz,up_bad
        pop hl : pop bc : pop bc
        or a
        jp z,nextm
        ld b,a
        ld e,a : ld d,0
        dec de
        call elem               ; the last one goes first
up_2:   push hl
        rst 18h
        pop de
        push hl : push af
        ex de,hl
        dec hl : dec hl : dec hl
        djnz up_2
        jp nextm
up_bad: ld hl,e_unpack
        jp error

; --------------------------------------------------------------------- x[y]
op_index: ld hl,5 : add hl,sp
        ld a,(hl) : cp T_LIST
        j z,ix_arr
        cp T_TUP
        j nz,ix_more
ix_arr: ld (vsp),sp
        pop af : push af
        cp T_BOOL+1
        j nc,ix_key
        pop af : pop de : pop af : pop hl
        push hl : push af : push de : push af
        call place
        call elem
        pop de : pop de : pop de : pop de
        rst 18h
        jp push
ix_key: cp T_BIG                ; a number, but one that is too big
        j z,pl_bad
        ld hl,e_key
        jp error
place:  push hl                 ; DE = the place for index DE in array HL
        call count
        bit 7,d
        j z,pl_1
        ex de,hl : add hl,de : ex de,hl
        j nc,pl_bad
pl_1:   ex de,hl : rst 20h : ex de,hl
        j nc,pl_bad
        pop hl
        ret
pl_bad: ld hl,e_range
        jp error

ix_more: call enter
        cp T_STR
        j z,ix_str
        cp T_DICT
        j nz,ix_no
        ld hl,(vsp) : inc hl
        call hashed
        ld a,5 : rst 28h : rst 10h
        call dfind
        j c,ix_none
        inc hl : inc hl : inc hl
        rst 18h
        jp two1
ix_none: ld hl,(pb)
        jp keyerr
ix_no:  ld hl,e_index
        jp error
ix_str: ld hl,(vsp) : inc hl
        ld a,(hl) : cp T_BOOL+1
        j nc,ix_key
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        inc hl : inc hl : call body
        bit 7,d
        j z,ix_s1
        ex de,hl : add hl,bc : ex de,hl
        j nc,pl_bad
ix_s1:  ld a,e : sub c : ld a,d : sbc a,b
        j nc,pl_bad
        add hl,de
        ld a,(hl) : call onechar
        jp two1

hashed: ld a,(hl) : cp T_LIST   ; pb = HL, the key there, if it may be one
        j z,ha_bad
        cp T_DICT
        j z,ha_bad
        ld (pb),hl
        ret
ha_bad: ld hl,e_hash
        jp error

op_puti: call enter             ; object, key, value
        ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,4 : rst 28h : ld (kslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        j pi_1
op_stoi: call enter             ; value, object, key
        ld hl,(vsp) : inc hl : ld (kslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        ld a,4 : rst 28h : ld (vslot),hl
pi_1:   call setitem
        ld a,12
        jp popbm
setitem: ld hl,(oslot)
        ld a,(hl) : cp T_DICT
        j z,dset
        cp T_LIST
        j nz,si_no
        call keyplace
        call elem
        jp putv
keyplace: ld hl,(kslot)         ; HL, DE = the list, and the place that the key says
        ld a,(hl) : cp T_BOOL+1
        j nc,ix_key
        inc hl : rst 10h : ex de,hl
        call theobj
        j place
si_no:  ld hl,e_item
        jp error

; Key at kslot of the dictionary at oslot becomes the value at vslot.
dset:   ld hl,(kslot)
        call hashed
        call theobj
        call dfind
        j c,ds_1
        inc hl : inc hl : inc hl
        jp putv
ds_1:   call theobj7            ; room for both first
        inc hl : inc hl
        call times3
        ld (need),hl
        call grow
        ld hl,(vslot) : push hl
        ld hl,(kslot) : ld (vslot),hl
        call append
        pop hl : ld (vslot),hl
        j append

op_deli: call enter             ; object, key
        ld hl,(vsp) : inc hl : ld (kslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        ld a,(hl) : cp T_DICT
        j z,dl_d
        cp T_LIST
        j nz,si_no
        call keyplace
        call cut1
        j dl_x
dl_d:   call dcut
dl_x:   ld a,8
        jp popbm
dcut:   ld hl,(kslot)           ; takes that key out
        call hashed
        call theobj
        call dfind
        jp c,ix_none
        ld (limit),hl
        ld de,6
        j cutx

; Takes element DE out of the array at oslot.
cut1:   call theobj
        call elem
        ld (limit),hl
        ld de,3
cutx:   push de                 ; so many bytes at limit
        call theobj
        push hl
        call count
        ex de,hl
        pop hl
        call elem               ; the end
        pop de : push de
        or a : sbc hl,de
        ld de,(limit) : sbc hl,de
        ld c,l : ld b,h
        ld l,e : ld h,d
        pop de : push de
        ex de,hl : add hl,de    ; HL from, DE to
        ld a,b : or c
        j z,cx_1
        ldir
cx_1:   ex de,hl                ; nothing is left there
        pop bc : push bc
        call zero
        call theobj
        ld a,7 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl)
        pop bc
        dec de
        ld a,c : cp 6           ; two elements
        j nz,cx_2
        dec de
cx_2:   ld (hl),d : dec hl : ld (hl),e
        ret

op_in:  call isin
        jp setb2
op_notin: call isin
        xor 1
        jp setb2
; A = 1: the value on top has the one below it in it.
isin:   ld (ip),bc
        ld hl,2 : add hl,sp : ld (vsp),hl
        call is_a
        ld bc,(ip)
        ld a,0
        ret c
        inc a
        ret
is_a:   inc hl
        ld a,(hl) : cp T_DICT
        j z,is_dict
        cp T_STR
        j z,is_str
        cp T_RNG
        j z,is_rng
        call isarr
        j z,is_arr
        ld hl,e_iter
        jp error
is_dict: inc hl : push hl
        ld a,3 : rst 28h
        call hashed
        pop hl
        rst 10h
        jp dfind
is_str: push hl
        ld a,4 : rst 28h
        ld a,(hl) : cp T_STR
        j z,is_s1
        ld hl,e_str
        jp error
is_s1:  call needle
        pop hl
        call haystack
        ld hl,0 : ld (rfrom),hl
        jp sfind
is_arr: ld (jslot),hl
        ld a,4 : rst 28h
        jp afind
is_rng: push hl
        ld a,4 : rst 28h
        ld a,(hl) : cp T_BOOL+1
        inc hl : rst 10h : ex de,hl
        pop hl
        ccf
        ret c                   ; (a fraction is never in it)
        inc hl : rst 10h
        ld a,HEAD : rst 28h
        ld c,(hl) : inc hl : ld b,(hl) : inc hl ; BC start, DE the number
        push hl : pop ix
        ld l,(ix+0) : ld h,(ix+1) ; HL the end
        bit 7,(ix+3)
        j nz,ir_dn
        ex de,hl : call scmp : ex de,hl
        j nc,ir_no              ; not below the end
        ld l,c : ld h,b
        call scmp
        j z,ir_1
        j c,ir_1
ir_no:  scf : ret
ir_1:   ex de,hl : or a : sbc hl,bc : ex de,hl
        ld l,(ix+2) : ld h,(ix+3)
        j ir_3
ir_dn:  call scmp
        j nc,ir_no
        ld l,c : ld h,b
        call scmp
        j c,ir_no
        or a : sbc hl,de : ex de,hl
        ld l,(ix+2) : ld h,(ix+3)
        call neghl
ir_3:   call udiv               ; n - start must be a multiple of step
        ld a,h : or l
        ret z
        scf
        ret

; DE = the place of the value at HL in the array at jslot, from 0; C = 1: not there.
afind:  ld (pb),hl
        ld de,0
af_1:   ld (want),de
        ld hl,(jslot) : inc hl : rst 10h
        push hl
        call count
        ex de,hl : rst 20h : ex de,hl
        pop hl
        ccf
        ret c
        call elem
        ld (pa),hl
        ld hl,(pb) : push hl
        ld a,1 : ld (eqm),a
        call cmp
        pop hl : ld (pb),hl
        ld de,(want)
        cp 2
        ret z
        inc de
        j af_1

; ------------------------------------------------------------------- slices
; Object, start, end, step: at vsp + 13, 9, 5 and 1.
op_slice: call enter
        ld hl,(vsp) : ld de,13 : add hl,de
        ld a,(hl)
        call seqtag
        j z,sl_0
        ld hl,e_index
        jp error
sl_0:   cp T_STR
        j nz,sl_1
        call body : ld l,c : ld h,b
        j sl_2
sl_1:   inc hl : rst 10h
        call count
sl_2:   ld (rlen),hl
        ld de,1 : call slarg
        j nc,sl_3
        ld de,1
sl_3:   ld (sstep),de
        ld a,d : or e
        j z,sl_zero
        bit 7,d
        j nz,sl_down
        ld de,9 : call slarg
        j nc,sl_4
        ld de,0
sl_4:   call clip
        ld (sfrom),de
        ld de,5 : call slarg
        j nc,sl_5
        ld de,(rlen)
sl_5:   call clip
        j sl_8
sl_zero: ld hl,e_step
        jp error
sl_down: ld de,9 : call slarg
        call nc,clipd
        j nc,sl_6
        ld de,(rlen) : dec de
sl_6:   ld (sfrom),de
        ld de,5 : call slarg
        call nc,clipd
        j nc,sl_8
        ld de,-1
sl_8:   ld (sto),de
        ld hl,(vsp) : ld de,13 : add hl,de
        ld a,(hl) : cp T_STR
        j z,sl_str
        call newr1
        ld hl,(sfrom) : ld (rfrom),hl
sl_9:   call slnext
        j c,sl_10
        ld hl,(vsp) : ld a,14 : rst 28h : rst 10h
        call elem
        rst 18h
        call setr2
        call append
        j sl_9
sl_10:  ld hl,(vsp) : ld de,13 : add hl,de
        ld a,(hl)
        ld hl,(r1+1)
        j sl_11
sl_str: ld hl,sl_12
        call build
sl_11:  ld de,16
        jp tw_1
sl_12:  ld hl,(vsp) : ld de,13 : add hl,de
        call body
        ex de,hl                ; DE the characters
        ld hl,(sfrom) : ld (rfrom),hl
        ld hl,(sstep) : dec hl
        ld a,h : or l
        j nz,sl_13
        ld hl,(sto) : ld bc,(sfrom) ; a piece as it is
        or a : sbc hl,bc
        ret c
        push hl
        ex de,hl : add hl,bc
        pop bc
        jp outn
sl_13:  push de
        call slnext
        pop hl
        ret c
        push hl
        add hl,de
        ld a,(hl) : call outc
        pop de
        j sl_13
; DE = the next place; C = 1: that was all.
slnext: ld hl,(rfrom) : ld de,(sto)
        ld a,(sstep+1) : rlca
        j c,sx_1
        call scmp
        ccf
        ret c
        j sx_2
sx_1:   ex de,hl : call scmp : ex de,hl
        ccf
        ret c
sx_2:   push hl
        ld bc,(sstep)
        or a : adc hl,bc
        jp po,sx_3
        ex de,hl                ; too far
sx_3:   ld (rfrom),hl
        pop de
        or a
        ret

slarg:  ld hl,(vsp) : add hl,de ; DE = the value at vsp + DE; C = 1: None
slargx: ld a,(hl) : cp T_BOOL+1
        j nc,sa_1
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        or a : ret
sa_1:   cp T_NONE
        scf
        ret z
        cp T_BIG
        jp nz,ix_key
        inc hl : rst 10h        ; far enough
        ld de,HEAD : add hl,de
        ld a,(hl) : or a
        ld de,32767
        ret z
        inc de
        ret
clip:   bit 7,d                 ; DE in 0..rlen, from the end if it is below 0
        ld hl,(rlen)
        j z,cp_1
        add hl,de : ex de,hl
        ret c
        ld de,0
        ret
cp_1:   rst 20h                 ; the smaller one
        ret nc
        ex de,hl
        ret
clipd:  bit 7,d                 ; the same, for steps back: in -1..rlen - 1; C = 0
        ld hl,(rlen)
        j z,cp_2
        add hl,de : ex de,hl
        ccf
        ret nc
        ld de,-1
        or a
        ret
cp_2:   dec hl
        ld a,h : and l : inc a
        j z,cp_3                ; there is nothing in it
        rst 20h
        ret nc
cp_3:   ex de,hl
        or a
        ret

; -------------------------------------------- what lists and dictionaries do
; A routine finds what it was passed at callee - 4 * n, argc of them, and the
; list or dictionary just above the function; it gives the value A, HL. The byte
; before it: least number of values * 16 + most.
arg1:   ld a,1
arg:    ld l,a : ld h,0         ; HL = where value A is, from 1. BC, DE stay
        push de
        add hl,hl : add hl,hl : ex de,hl
        ld hl,(callee) : or a : sbc hl,de
        pop de
        ret
self:   ld hl,(callee) : ld a,4 : rst 28h ; oslot = where the object is, HL = the object
        ld (oslot),hl
        inc hl : rst 10h
        ret
intarg: call arg                ; DE = value A, which must be a number
        call slargx
        ret nc
        jp ix_key

        db 11h
a_append: call arg1 : ld (vslot),hl
        call self
        call append
retnone: ld a,T_NONE
        ld hl,0
        ret
        db 11h
a_extend: call listarg
        call self
        call appall
        j retnone
        db 01h
a_pop:  call self
        call count
        ld a,h : or l
        jp z,pl_bad
        dec hl : ex de,hl
        ld a,(argc) : or a
        j z,a_pop2
        ld a,1 : call intarg
        call theobj
        call place
a_pop2: push de
        call theobj
        call elem
        rst 18h
        call setr2
        pop de
        call cut1
retr2:  ld a,(r2) : ld hl,(r2+1)
        ret
        db 22h
a_insert: ld a,2 : call arg : ld (vslot),hl
        call self
        call count : ld (rlen),hl
        call append
        ld a,1 : call intarg
        call clip
        ld (want),de
        call theobj
        ld de,(rlen)
        call last_to
        j retnone
        db 11h
a_index: call a_find
        ex de,hl
        xor a
        ret
a_find: call self
        ld hl,(oslot) : ld (jslot),hl
        call arg1
        call afind
        ret nc
        ld hl,e_notin
        jp error
        db 11h
a_remove: call a_find
        call cut1
        j retnone
        db 11h
a_count: call self
        ld hl,(oslot) : ld (jslot),hl
        ld hl,0 : ld (left),hl
        call arg1
        call afind
ac_1:   j c,ac_2
        ld hl,(left) : inc hl : ld (left),hl
        inc de
        call af_1
        j ac_1
ac_2:   ld hl,(left)
        xor a
        ret
        db 00h
a_reverse: call self
        push hl
        call count
        ld a,h : or l
        j z,rv_x
        dec hl : ex de,hl
        pop hl : push hl
        call elem
        ex (sp),hl              ; the last one
        ld de,0 : call elem     ; the first one
        pop de
arv_1:   rst 20h
        j nc,retnone
        ld b,3
arv_2:   ld a,(de) : ld c,(hl) : ld (hl),a : ld a,c : ld (de),a
        inc hl : inc de
        djnz arv_2
        ex de,hl
        ld bc,-6 : add hl,bc
        ex de,hl
        j arv_1
rv_x:   pop hl
        j retnone
        db 00h
a_clear: call self
        ld a,5 : rst 28h
        xor a : ld (hl),a : inc hl : ld (hl),a : inc hl : ld (hl),a : inc hl : ld (hl),a
        j retnone
        db 00h
a_copy: call self
        ld hl,(oslot) : ld (jslot),hl
        call newr1
        call appall
        ld hl,(jslot) : ld a,(hl)
        ld hl,(r1+1)
        ret

; Element DE of array HL goes to place want, the ones from there on make room.
last_to: push hl : push de
        ld de,(want)
        call elem
        pop de : ex (sp),hl
        call elem               ; HL the element, (SP) where to
        rst 18h
        ld (nbuf),a : ld (nbuf+1),hl
        ld hl,-2 : add hl,de    ; (rst 18h left DE at its end)
        pop de
        or a : sbc hl,de        ; so many bytes
        ld c,l : ld b,h
        push de
        j z,lt_a
        add hl,de : dec hl      ; from the end down
        ld e,l : ld d,h
        inc de : inc de : inc de
        lddr
lt_a:   pop de
        ld hl,nbuf
        ldi : ldi : ldi
        ret

        db 12h
d_get:  call arg1
        call hashed
        call self
        call dfind
        j c,dg_1
        inc hl : inc hl : inc hl
        rst 18h
        ret
dg_1:   ld a,(argc) : cp 2
        j c,retnone
        call arg
        rst 18h
        ret
        db 12h
d_pop:  call arg1 : ld (kslot),hl
        call hashed
        call self
        call dfind
        j nc,dp_1
        ld a,(argc) : cp 2
        j z,dg_1
        jp ix_none
dp_1:   inc hl : inc hl : inc hl
        rst 18h
        call setr2
        call dcut
        jp retr2
        db 00h
d_keys: xor a
        j dk_0
        db 00h
d_values: ld a,1
        j dk_0
        db 00h
d_items: ld a,2
dk_0:   ld (argi),a
        call newr1
        ld hl,0 : ld (rfrom),hl
dk_1:   ld hl,(callee) : ld a,5 : rst 28h : rst 10h
        call count
        ld de,(rfrom)
        ex de,hl : rst 20h
        j nc,dk_ret
        ld a,(argi) : cp 2
        j z,dk_2
        rst 28h
        call dk_put
dk_3:   ld hl,(rfrom) : inc hl : inc hl : ld (rfrom),hl
        j dk_1
dk_put: ex de,hl                ; element HL behind the array at oslot
        ld hl,(callee) : ld a,5 : rst 28h : rst 10h
        call elem
        rst 18h
        call setr2
        jp append
dk_2:   call newarr             ; a tuple of both, in the list first
        ld a,T_TUP
        call setr2
        call append
        ld a,(r2) : ld hl,(r2+1)
        ld (keyv),a : ld (keyv+1),hl
        ld hl,keyv : ld (oslot),hl
        ld hl,(rfrom) : call dk_put
        ld hl,(rfrom) : inc hl : call dk_put
        ld hl,r1 : ld (oslot),hl
        j dk_3
dk_ret: ld a,(r1) : ld hl,(r1+1)
        ret

; Puts the list below in order, by the keys in the list on top, or by itself:
; below them whether it is the other way round. Every element goes to its place
; among the ones before it, found by halving; equal ones stay as they are.
op_sort: call enter             ; reverse, list, keys
        ld hl,(vsp) : ld de,9 : add hl,de
        rst 18h
        call truth
        ld a,0
        j z,so_0
        inc a
so_0:   ld (argi),a
        ld hl,1 : ld (rlen),hl
so_1:   ld hl,(vsp) : inc hl : inc hl : rst 10h
        call count : ex de,hl
        ld hl,(rlen) : rst 20h
        j nc,so_end
        ld hl,0 : ld (rfrom),hl
        ld hl,(rlen)
so_2:   ld (rnum),hl
so_3:   ld hl,(rfrom) : ld de,(rnum) : rst 20h
        j nc,so_6
        add hl,de : srl h : rr l
        ld (want),hl
        ex de,hl
        ld hl,(vsp) : inc hl : inc hl : rst 10h
        push hl
        call elem : ld (pb),hl
        pop hl
        ld de,(rlen) : call elem : ld (pa),hl
        xor a : ld (eqm),a
        call cmp
        ld b,a
        ld a,(argi) : or a
        ld a,1
        j z,so_4
        ld a,4
so_4:   cp b
        ld hl,(want)
        j z,so_2
        inc hl : ld (rfrom),hl
        j so_3
so_6:   ld hl,(rfrom) : ld (want),hl
        ld hl,(vsp) : inc hl : inc hl : rst 10h
        push hl
        ld de,(rlen) : call last_to
        ld hl,(vsp) : ld a,6 : rst 28h : rst 10h
        pop de : rst 20h
        j z,so_8                ; it is the list itself
        ld de,(rlen) : call last_to
so_8:   ld hl,(rlen) : inc hl : ld (rlen),hl
        ld a,(INTFLG) : or a
        j z,so_1
        call stopped
        j z,so_1
        jp dobreak
so_end: ld a,12
        jp popbm
