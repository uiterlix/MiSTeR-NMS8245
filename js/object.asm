; Objects and arrays. An object is an array with names and values in turn: names
; that are numbers first, in order. An error is an object with another tag.

op_obj: call enter
        call newarr
        ld a,T_OBJ
        jp pushm
op_arr: call enter
        call newarr
        ld a,T_ARR
        jp pushm

; Element DE of the array at oslot becomes the value at vslot; the array gets
; longer if it has to.
setel:  ld (want),de
stx_1:   call theobj7
        ld de,(want) : rst 20h
        j z,append              ; right behind the last one
        j nc,st_in
        ex de,hl                ; undefined in between
        ld de,10000 : rst 20h
        jp nc,ap_mem
        ld hl,(vslot) : push hl
        ld hl,undef : ld (vslot),hl
        call append
        pop hl : ld (vslot),hl
        j stx_1
st_in:  call theobj
        call elem
        jp putv

op_append: call enter
        ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        call append
        ld a,4
        jp popbm

; --------------------------------------------------------------- properties
; The object is the one at oslot, and the name the value keyv, which gc knows about.

; The name as text: sptr, slen; kref is the string itself.
keytext: ld hl,keyv
        call tostrx
        ld hl,(keyv+1) : ld (kref),hl
        call body1
        ld (sptr),hl : ld (slen),bc
        ret

; Looks for that name in object HL. C = 0: HL is where its value is.
findp:  push hl
        ld hl,(slen) : ld a,HEAD : rst 28h : ld (tmp2),hl
        pop hl
        ld a,7 : rst 28h
        ld c,(hl) : inc hl : ld b,(hl)
        srl b : rr c
        ld a,b : or c
        scf
        ret z
        dec hl : dec hl : dec hl
        rst 10h
        ld a,HEAD : rst 28h
fp_1:   ld (ent),hl
        push bc
        inc hl : rst 10h
        ld de,(kref) : rst 20h
        j z,fp_yes
        ld a,(tmp2) : cp (hl)
        j nz,fpx_2
        inc hl
        ld a,(tmp2+1) : cp (hl)
        j nz,fpx_2
        ld a,HEAD-1 : rst 28h
        ld de,(sptr) : ld bc,(slen)
fpx_3:   ld a,b : or c
        j z,fp_yes
        ld a,(de) : inc de
        cpi
        j z,fpx_3
fpx_2:   pop bc
        ld hl,(ent) : ld a,6 : rst 28h
        dec bc
        ld a,b : or c
        j nz,fp_1
        scf
        ret
fp_yes: pop bc
        ld hl,(ent) : inc hl : inc hl : inc hl
        or a
        ret

; Is the name a number, for an array? C = 0: it is DE; C = 1: it is a text.
arrkey: ld a,(keyv) : or a
        ld de,(keyv+1)
        ret z
        call keytext
numname: ld bc,(slen)           ; the text at sptr
        ld a,b : or a
        j nz,nn_no
        ld a,c : dec a : cp 5
        j nc,nn_no
        ld b,c
        ld de,0
        ld hl,(sptr)
        ld a,(hl) : cp '0'
        j nz,nn_1
        dec c                   ; "0", but not "01"
        j nz,nn_no
nn_1:   ld a,(hl) : inc hl
        call isdigit
        ret c
        sub '0'
        push hl
        ld hl,3276 : or a : sbc hl,de
        j c,nn_2
        ld l,e : ld h,d
        add hl,hl : add hl,hl : add hl,de : add hl,hl
        rst 28h
        ex de,hl
        pop hl
        djnz nn_1
        ld a,d : rlca
        ret
nn_2:   pop hl
nn_no:  scf
        ret

; Is the text at sptr the one at HL, with its length before it? Z = 1: yes.
isname: ld c,(hl) : inc hl
        ld a,(slen+1) : or a
        ret nz
        ld a,(slen) : cp c
        ret nz
        ld b,c
        ld de,(sptr)
is_1:   ld a,(de) : cp (hl)
        ret nz
        inc hl : inc de : djnz is_1
        ret
s_length: db 6, "length"
s_name: db 4, "name"
s_message: db 7, "message"

; A, HL = the value with the text at sptr as its name in the list at HL.
sfind:  ld a,(hl) : or a
        j z,gp_un
        push hl
        call isname
        pop hl
        ld a,(hl) : inc hl
        j z,sf_1
        rst 28h
        inc hl : inc hl : inc hl
        j sfind
sf_1:   rst 28h
        rst 18h
        ret
gp_un:  ld a,T_UNDEF
        ld hl,0
        ret

; A, HL = property keyv of the value at oslot.
getprop: ld hl,(oslot)
        ld a,(hl)
        cp T_ARR
        j z,gp_arr
        cp T_OBJ
        j z,gp_obj
        cp T_STR
        jp z,gp_str
        cp T_ERR
        j z,gp_obj
        cp T_UNDEF
        j z,gp_bad
        cp T_NULL
        j z,gp_bad
        push af
        call keytext
        pop af
        cp T_FUN
        j z,gp_fun
        cp T_MOD
        j z,gp_mod
        cp T_NAT
        j z,gp_nof
        cp T_SCR
        j z,gp_nof
        ld hl,numtab
        j sfind
gp_nof: ld hl,e_aprop
        jp error
gp_bad: ld hl,e_index
        jp error
gp_mod: call theobj
        inc hl : inc hl
        j sfind
gp_fun: ld hl,s_length : call isname
        j nz,gp_nof
        call theobj
        ld a,9 : rst 28h
        ld l,(hl) : ld h,0
        xor a
        ret
gp_obj: call keytext
        call theobj
        call findp
        j c,gp_un
        rst 18h
        ret
gp_arr: call arrkey
        j c,gp_an
        push de
        call theobj
        pop de
        push hl
        call count : ex de,hl   ; HL the place, DE how many
        rst 20h
        ex de,hl
        pop hl
        j nc,gp_un
        call elem
        rst 18h
        ret
gp_an:  ld hl,s_length : call isname
        j nz,gp_am
        call theobj7
        xor a
        ret
gp_am:  ld hl,arrtab
        j sfind
gp_str: call arrkey
        j c,gp_sn
        push de
        call strobj             ; BC its length
        pop de
        ex de,hl
        or a : sbc hl,bc : add hl,bc
        j nc,gp_un
        add hl,de
        ld a,(hl)
        jp onechar
strobj: ld hl,(oslot)
        jp body
gp_sn:  ld hl,s_length : call isname
        j nz,gp_sm
        call strobj
        ld l,c : ld h,b
        xor a
        ret
gp_sm:  ld hl,strtab
        jp sfind

; Property keyv of the object at oslot becomes the value at vslot.
setprop: ld hl,(oslot)
        ld a,(hl)
        cp T_ARR
        j z,sp_arr
        cp T_OBJ
        j z,sp_obj
        cp T_ERR
        jp nz,gp_bad
sp_obj: call keytext
        call theobj
        call findp
        jp nc,putv
        ld hl,(vslot) : ld (pslot),hl
        ld hl,keyv : ld (vslot),hl
        call append
        ld hl,(pslot) : ld (vslot),hl
        call append
; Names that are numbers come first, in order.
        call keytext
        call numname
        ret c
        ld (num),de
        call theobj7
        ex de,hl : dec de : dec de
        call theobj
        call elem
or_up:  ld (ent),hl             ; HL: where it is now
        call theobj
        ld a,5 : rst 28h : rst 10h
        ld a,HEAD : rst 28h
        ld de,(ent) : rst 20h
        ret z                   ; it is the first one
        ld hl,-6 : add hl,de
        push hl
        inc hl : rst 10h
        call body1 : ld (sptr),hl : ld (slen),bc
        call numname
        j c,or_sw
        ld hl,(num) : rst 20h
        j c,or_sw
        pop hl
        ret
or_sw:  pop hl : push hl
        ld de,(ent)
        ld b,6
or_3:   ld c,(hl) : ld a,(de)
        ld (hl),a : ld a,c : ld (de),a
        inc hl : inc de : djnz or_3
        pop hl
        j or_up

sp_arr: call arrkey
        j c,sp_an
        bit 7,d
        jp z,setel
sp_bad: ld hl,e_aprop
        jp error
sp_an:  ld hl,s_length : call isname
        j nz,sp_bad
        ld hl,(vslot)
        ld a,(hl) : or a
        j nz,sp_len
        inc hl : rst 10h
        ld a,h : rlca
        j c,sp_len
        ex de,hl
        call theobj7
        rst 20h
        ret z
        j c,sp_l1
        ld (rfrom),de           ; shorter
        or a : sbc hl,de
        ld (rnum),hl
        jp cut
sp_l1:  ld hl,undef : ld (vslot),hl ; longer
        dec de
        jp setel
sp_len: ld hl,e_length
        jp error

; ------------------------------------------------------------- instructions
refname: ld a,(bc) : inc bc : ld l,a ; a name in the bytecode
        ld a,(bc) : inc bc : ld h,a
        ld (keyv+1),hl
        ld a,T_STR : ld (keyv),a
        ret
topkey: ld hl,(vsp) : inc hl    ; the name on the stack; HL = where the object is
        ld de,keyv
        ldi : ldi : ldi
        inc hl
        ld (oslot),hl
        ret

op_getp: call refname
        call enter
        ld hl,(vsp) : inc hl : ld (oslot),hl
        call getprop
        jp one1

op_index: ld hl,1 : add hl,sp
        ld a,(hl) : or a
        j nz,ix_1
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        inc hl : inc hl
        ld a,(hl) : cp T_ARR
        j nz,ix_1
        inc hl : rst 10h        ; a number in an array: the short way
        ld a,7 : rst 28h
        push hl
        rst 10h
        ex de,hl
        rst 20h
        j nc,ix_2
        ld e,l : ld d,h
        add hl,hl : add hl,de
        ex de,hl
        pop hl
        dec hl : dec hl
        rst 10h
        add hl,de
        ld a,HEAD : rst 28h
        rst 18h
        ex af,af'
        pop af : pop af : pop af : pop af
        ex af,af'
        jp push
ix_2:   pop hl
ix_1:   call enter
        call topkey
        call getprop
        jp two1

op_length: pop af : pop hl
        cp T_ARR
        j nz,le_1
        call count
        xor a
        jp push
le_1:   cp T_STR
        j nz,le_2
        rst 10h
        ld de,-HEAD : add hl,de
        xor a
        jp push
le_2:   push hl : push af
        call enter
        ld hl,o_length : ld (keyv+1),hl
        ld a,T_STR : ld (keyv),a
        ld hl,(vsp) : inc hl : ld (oslot),hl
        call getprop
        jp one1

op_setp: call refname           ; object, value: the value stays
        call enter
        call putname
        ld hl,(vsp) : inc hl
        rst 18h
        jp two1
op_putp: call refname
        call enter
        call putname
        ld a,8
        jp popbm
op_init: call refname           ; the object stays
        call enter
        call putname
        ld a,4
        jp popbm
putname: ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,4 : rst 28h : ld (oslot),hl
        jp setprop

op_seti: call enter             ; object, name, value
        call putidx
        ld hl,(vsp) : inc hl
        rst 18h
        ld de,12
        jp tw_1
op_puti: call enter
        call putidx
        ld a,12
        jp popbm
op_initi: call enter
        call putidx
        ld a,8
        jp popbm
putidx: ld hl,(vsp) : inc hl : ld (vslot),hl
        ld a,4 : rst 28h
        ld de,keyv
        ldi : ldi : ldi
        inc hl
        ld (oslot),hl
        ld a,(hl) : cp T_ARR
        jp nz,setprop
        ld a,(keyv) : or a
        jp nz,setprop
        call theobj             ; a number in an array: the short way
        push hl
        call count
        ld de,(keyv+1) : ex de,hl
        rst 20h
        ex de,hl
        pop hl
        jp nc,setprop
        call elem
        jp putv

op_meth: call refname           ; object: that, and its function
        call enter
        ld hl,(vsp) : inc hl : ld (oslot),hl
        call getprop
        jp pushm
op_methi: call enter            ; object, name
        call topkey
        call getprop
        jp one1

op_in:  call enter              ; name, object
        ld hl,(vsp) : inc hl : ld (oslot),hl
        ld a,4 : rst 28h
        ld de,keyv
        ldi : ldi : ldi
        ld hl,(oslot) : ld a,(hl)
        cp T_ARR
        j z,io_a
        cp T_OBJ
        j z,io_o
        cp T_ERR
        jp nz,gp_bad
io_o:   call keytext
        call theobj
        call findp
        j c,io_no
io_yes: ld a,1
        jp yesno
io_no:  xor a
        jp yesno
io_a:   call arrkey
        j c,io_l
        push de
        call theobj7
        pop de
        ex de,hl : rst 20h
        j c,io_yes
        j io_no
io_l:   ld hl,s_length : call isname
        j z,io_yes
        j io_no

op_delete: call enter           ; object, name
        call topkey
        ld hl,(oslot) : ld a,(hl)
        cp T_OBJ
        jp nz,gp_bad
        call keytext
        call theobj
        call findp
        j c,io_yes
        call theobj             ; what is behind it moves up
        ld a,7 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl)
        dec de : dec de
        ld (hl),d : dec hl : ld (hl),e
        call theobj
        call elem               ; the last one is there
        ld de,(ent)
        or a : sbc hl,de
        ld c,l : ld b,h
        ld hl,6 : add hl,de
        ld a,b : or c
        j z,de_1
        ldir
de_1:   ld b,6
de_2:   xor a : ld (de),a : inc de : djnz de_2
        j io_yes

v_comma: db T_STR : dw o_comma
undef:  db T_UNDEF, 0, 0
