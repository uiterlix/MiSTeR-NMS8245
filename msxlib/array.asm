; Arrays: objects with a block that has their elements, for Python and JavaScript.
; oslot, vslot and jslot say where a value is: on the stack or in r1 and so on, where
; gc finds it.

elem:   ld a,5 : rst 28h : rst 10h ; HL = element DE of array HL
        add hl,de : add hl,de : add hl,de
        ld de,HEAD : add hl,de
        ret
theobj: ld hl,(oslot) : inc hl : rst 10h
        ret
theobj7: ld hl,(oslot) : inc hl : rst 10h ; how many elements it has
count:  ld a,7 : rst 28h : rst 10h
        ret
putv:   ex de,hl                ; the value at vslot goes to HL
        ld hl,(vslot)
        ldi : ldi : ldi
        ret

; HL = a new array with nothing in it. vsp must be right.
newarr: ld a,K_ARR : ld (akind),a
        ld hl,9 : call alloc
        push hl
        ld a,5 : rst 28h
        xor a
        ld (hl),a : inc hl : ld (hl),a : inc hl : ld (hl),a : inc hl : ld (hl),a
        pop hl
        ret
newr1:  call newarr             ; r1 = a new list, for append
        ld (r1+1),hl
        ld a,T_LIST : ld (r1),a
        ld hl,r1 : ld (oslot),hl
        ret
setr2:  ld (r2),a : ld (r2+1),hl ; r2 = the value A, HL, for append
        ld hl,r2 : ld (vslot),hl
        ret

; The block of the array at oslot gets room for need bytes.
grow:   call theobj
        ld a,5 : rst 28h : rst 10h
        ld a,h : or l
        j z,gw_new
        ld e,(hl) : inc hl : ld d,(hl) : dec hl
        push hl
        ld hl,(need) : ld a,HEAD : rst 28h
        or a : sbc hl,de        ; so much more
        pop de                  ; DE the block
        ret c
        ret z
        ld (asize),hl
        ex de,hl                ; easy at the end of the heap
        push hl
        ld a,(hl) : inc hl : ld h,(hl) : ld l,a
        pop de : push de
        add hl,de
        ld de,(hp) : rst 20h
        pop de                  ; DE the block
        j nz,gw_new
        push de
        call room
        pop de
        j c,gw_new
        ld (hp),hl
        ex de,hl                ; its size
        ld e,(hl) : inc hl : ld d,(hl)
        push hl
        ld hl,(asize) : add hl,de
        ex de,hl
        pop hl
        ld (hl),d : dec hl : ld (hl),e
        ld bc,(asize)
        ld hl,(hp) : or a : sbc hl,bc
; Clears BC bytes at HL.
zero:   ld a,b : or c
        ret z
        ld (hl),0 : inc hl
        dec bc
        j zero
gw_new: ld hl,(need)            ; half as much again, if there is room
        ld e,l : ld d,h
        srl h : rr l
        add hl,de : ld a,HEAD+3 : rst 28h
        ld (asize),hl
        call room
        j nc,gw_1
        call gc
        call room
        j nc,gw_1
        ld hl,(need) : ld a,HEAD : rst 28h
        ld (asize),hl
gw_1:   ld a,K_VALS : ld (akind),a
        ld hl,(asize) : call alloc
        push hl
        call theobj
        ld a,5 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl) ; DE the old one
        pop bc
        ld (hl),b : dec hl : ld (hl),c
        ld a,d : or e
        j z,gw_2
        push bc
        ex de,hl
        ld c,(hl) : inc hl : ld b,(hl) : inc hl
        inc hl : inc hl : inc hl
        ex (sp),hl
        push hl
        ld a,HEAD : rst 28h
        ex de,hl
        ld hl,-HEAD : add hl,bc : ld c,l : ld b,h
        pop hl : ex (sp),hl     ; HL old, DE new, BC how many
        ld a,b : or c
        j z,gw_3
        ldir
gw_3:   pop hl                  ; from DE until the end
        ld c,(hl) : inc hl : ld b,(hl) : dec hl
        add hl,bc
        or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        j zero
gw_2:   ld l,c : ld h,b
        ld c,(hl) : inc hl : ld b,(hl)
        ld a,HEAD-1 : rst 28h
        ex de,hl
        ld hl,-HEAD : add hl,bc : ld c,l : ld b,h
        ex de,hl
        j zero

times3: ld e,l : ld d,h         ; HL * 3; DE stays what it was
        add hl,hl
        j c,ap_mem
        add hl,de
        ret nc
ap_mem: ld hl,e_mem
        jp error

append: call theobj7            ; the value at vslot behind the array at oslot
        inc hl
        call times3
        ld (need),hl
        call grow
        call theobj
        ld a,7 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl)
        inc de : ld (hl),d : dec hl : ld (hl),e
        dec de
        ld a,l : sub 7 : ld l,a
        j nc,ap_1
        dec h
ap_1:   call elem
        jp putv

; All elements of the array at jslot behind the one at oslot.
appall: ld hl,(jslot) : inc hl : rst 10h
        call count
        push hl
        call theobj7
        pop de
        add hl,de
        j c,ap_mem
        call times3
        ld (need),hl
        call grow
        ld hl,(jslot) : inc hl : rst 10h
        push hl
        call count
        push hl                 ; so many
        call theobj
        push hl
        call count : ex de,hl
        pop hl : push hl
        call elem
        ex de,hl                ; DE: where they go
        pop hl : ld a,7 : rst 28h
        ld c,(hl) : inc hl : ld b,(hl)
        ex (sp),hl : push hl
        add hl,bc : ld c,l : ld b,h
        pop hl : ex (sp),hl
        ld (hl),b : dec hl : ld (hl),c
        pop hl
        push de
        call times3
        ld c,l : ld b,h
        pop de : pop hl
        ld a,b : or c
        ret z
        ld a,5 : rst 28h : rst 10h
        ld a,HEAD : rst 28h
        ldir
        ret

