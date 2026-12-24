; Memory, for Python and JavaScript. Objects are made at the end of the heap. When that comes too near the
; stack, the ones in use are marked, starting from the stack, the variables and
; keyv and so on, and moved together.

; HL = a new object of HL bytes, its kind in akind. vsp must be right.
alloc:  ld (asize),hl
        call room
al_first: j nc,al_ok
        ld a,(comp) : or a
        j nz,al_no
        call gc
        call room
        j c,al_no
al_ok:  ld de,(hp)
        ld (hp),hl
        ld hl,(asize)
        ex de,hl
        ld (hl),e : inc hl : ld (hl),d : inc hl
        inc hl : inc hl
        ld a,(akind) : ld (hl),a
        ld de,-4 : add hl,de
        ret
al_no:  ld hl,e_mem
        jp error
room:   ld hl,(hp) : ld de,(asize) ; HL = the end then; C = 1: asize does not fit
        add hl,de
        ret c
        ex de,hl
        ld a,(comp) : or a
        j nz,ro_1
        ld hl,STACK-RESERVE
        sbc hl,de
        ret c
        ld hl,(vsp) : ld bc,-MARGIN : add hl,bc
        j ro_2
ro_1:   ld hl,(cp0)
ro_2:   or a : sbc hl,de
        ex de,hl
        ret

gc:     ld hl,(ip) : ld de,(code)
        or a : sbc hl,de : ld (iprel),hl
        xor a : ld (gmode),a : ld (gover),a
        ld hl,(vsp) : ld de,-100 : add hl,de : ld (mlim),hl
        ld hl,(hp) : ld (msp),hl ; free memory holds what is still to be looked at
        call roots
        ld hl,(globals)         ; variables that have a value
gc_1:   ld a,h : or l
        j z,gc_2
        push hl
        ld a,7 : rst 28h
        ld a,(hl) : rrca        ; F_DEF, and more in other bits
        pop hl : push hl
        call c,mark
        call drain
        pop hl
        ld a,5 : rst 28h : rst 10h
        j gc_1
gc_2:   ld a,(gover) : or a     ; it did not all fit there
        j z,gc_4
        xor a : ld (gover),a
        call all
        j gc_2
gc_4:   ld hl,globals           ; the others go, if no bytecode has them
gc_5:   ld e,(hl) : inc hl : ld d,(hl) : dec hl ; HL: where the address of one is
gc_6:   ld a,d : or e
        j z,gc_7
        push hl
        inc de : ld a,(de) : dec de
        rlca
        j nc,gc_61
        pop hl
        ld hl,5 : add hl,de
        j gc_5
gc_61:  ld hl,5 : add hl,de
        ld e,(hl) : inc hl : ld d,(hl)
        pop hl
        ld (hl),e : inc hl : ld (hl),d : dec hl
        j gc_6
gc_7:   ld de,heap              ; where they move to
        ld hl,heap
gc_8:   ld bc,(hp) : ld a,l : cp c
        j nz,gc_81
        ld a,h : cp b
        j z,gc_9
gc_81:  ld c,(hl) : inc hl : ld b,(hl)
        bit 7,b
        j z,gc_10
        res 7,b
        inc hl : ld (hl),e : inc hl : ld (hl),d
        dec hl : dec hl
        ex de,hl : add hl,bc : ex de,hl
gc_10:  dec hl
        add hl,bc
        j gc_8
gc_9:   ld (gto),de
        ld a,1 : ld (gmode),a
        call roots
        call all
        ld hl,(globals) : ld a,h : or l
        j z,gc_11
        inc hl : inc hl : rst 10h
        ld (globals),hl
gc_11:  call move
        ld hl,(iprel) : ld de,(code) : add hl,de : ld (ip),hl
        ret

; Everything that is in use in itself.
roots:  ld hl,(vsp) : inc hl
ro_a:   ld de,STACK : rst 20h
        j nc,ro_b
        push hl
        ld a,(hl) : inc hl : rlca
        call c,visitd
        pop hl
        inc hl : inc hl : inc hl : inc hl
        j ro_a
ro_b:   ld hl,keyv : ld b,NTEMPS ; keyv, r1 and so on
ro_c:   push bc : push hl
        ld a,(hl) : inc hl : rlca
        call c,visitd
        pop hl : pop bc
        inc hl : inc hl : inc hl
        djnz ro_c
        ld hl,(open) : ld a,h : or l
        ld hl,open
        call nz,visitd
        ld a,(gmode) : or a
        ret z
        ld hl,(code)            ; no value, but the function that runs is on the stack
        ld a,h : or l
        ret z
        inc hl : inc hl : rst 10h
        ld (code),hl
        ret
visitd: call visit

; What is on the list.
drain:  ld a,(gmode) : or a
        ret nz
dr_1:   ld hl,(msp) : ld de,(hp) : rst 20h
        ret z
        dec hl : ld d,(hl) : dec hl : ld e,(hl)
        ld (msp),hl
        ex de,hl
        call scan
        j dr_1

; Looks at every object that is marked.
all:    ld hl,heap
an_1:   ld de,(hp) : rst 20h
        ret z
        ld c,(hl) : inc hl : ld b,(hl) : dec hl
        bit 7,b
        j z,an_2
        res 7,b
        push hl : push bc
        call scan
        call drain
        pop bc : pop hl
an_2:   add hl,bc
        j an_1

; HL: where the address of an object is.
visit:  ld a,(gmode) : or a
        j nz,vi_1
        rst 10h
mark:   ld a,h : cp heap/256    ; part of this program: it stays where it is
        ret c
        j nz,mk_0
        ld a,l : cp heap&255
        ret c
mk_0:   inc hl : bit 7,(hl)
        ret nz
        set 7,(hl)
        dec hl
        ex de,hl
        ld hl,(msp) : ld bc,(mlim)
        or a : sbc hl,bc : add hl,bc
        j nc,mk_1
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld (msp),hl
        ret
mk_1:   ld a,1 : ld (gover),a
        ret
vi_1:   ld e,(hl) : inc hl : ld d,(hl)
        ld a,d : or e
        ret z                   ; op_func is still busy with it
        inc de : inc de
        inc de : ld a,(de) : ld (hl),a
        dec hl
        dec de : ld a,(de) : ld (hl),a
        ret

; Visits what object HL refers to.
scan:   push hl
        ld a,4 : rst 28h
        ld a,(hl)
        inc hl
        pop de                  ; DE the object, HL its place 5
        or a
        ret z                   ; a string: nothing
        cp K_FUNC
        j c,sn_cell
        j z,sn_fun
        cp K_UP
        j c,sn_code
        j z,sn_up
        cp K_ARR
        j nz,sn_vals
sn_obj: ld a,(hl) : inc hl : or (hl) ; one address, or 0
        ret z
        dec hl
        j visit
sn_up:  push hl
        call sn_obj
        pop hl
        ld a,4 : rst 28h
sn_v:   ld a,(hl) : inc hl : rlca
        j c,visit
        ret
sn_cell: ld a,(gmode) : or a
        push hl
        call nz,sn_obj
        pop hl
        inc hl : inc hl : inc hl
        j sn_v
sn_fun: call sn_size            ; its code, and variables from outside
        push bc : push hl
        call visit
        pop hl : pop bc
        ld a,FSIZE-HEAD : rst 28h
sn_f1:  ld a,l : cp c
        j nz,sn_f2
        ld a,h : cp b
        ret z
sn_f2:  push bc : push hl
        call visit
        pop hl : pop bc
        inc hl : inc hl
        j sn_f1
sn_size: push hl                ; BC = the end of object DE; HL stays
        ex de,hl
        ld c,(hl) : inc hl : ld b,(hl) : dec hl
        res 7,b
        add hl,bc
        ld c,l : ld b,h
        pop hl
        ret
sn_vals: call sn_size
sn_v1:  inc hl : inc hl         ; whole ones only
        ld a,l : sub c : ld a,h : sbc a,b
        ret nc
        dec hl : dec hl
        ld a,(hl) : inc hl : rlca
        j nc,sn_v2
        push bc : push hl
        call visit
        pop hl : pop bc
sn_v2:  inc hl : inc hl
        j sn_v1
sn_code: call sn_size
sn_4:   ld a,l : cp c
        j nz,sn_41
        ld a,h : cp b
        ret z
sn_41:  ld a,(hl) : inc hl
        cp ONE
        j c,sn_4
        cp TWO
        j c,sn_5
        cp REF
        j c,sn_6
        cp MORE
        j nc,sn_7
        push bc : push hl
        call visit
        pop hl : pop bc
        j sn_6
sn_7:   inc hl : inc hl : inc hl ; O_FUNC, and as many bytes as it says
        ld a,(hl) : dec hl : dec hl : dec hl
        add a,3 : rst 28h
sn_6:   inc hl
sn_5:   inc hl
        j sn_4

; Moves the objects, and takes the marks off.
move:   ld hl,heap
mv_1:   ld de,(hp) : rst 20h
        j z,mv_end
        ld c,(hl) : inc hl : ld b,(hl)
        bit 7,b
        j z,mv_2
        res 7,b : ld (hl),b
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        dec hl : dec hl : dec hl
        rst 20h
        j z,mv_3
        ldir
        j mv_1
mv_2:   dec hl
mv_3:   add hl,bc
        j mv_1
mv_end: ld hl,(gto) : ld (hp),hl
        ret
