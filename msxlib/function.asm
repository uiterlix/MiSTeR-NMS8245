; Functions, and variables that live on in them, for Python and JavaScript.

; ----------------------------------------------------- variables in functions
; A variable that a function inside its own uses stays where it is on the
; stack as long as it is there; the function has an object that says where.
; When it leaves the stack its value moves to that object. open is the list of
; those that are still there, the deepest in the stack first.
gup:    ld hl,(fp) : inc hl : rst 10h ; HL = the value of this function's variable
        ld a,(bc) : inc bc
        rst 28h : rst 10h
        ld a,7 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        ld a,d : or e
        ret z
        ex de,hl
        ret

op_getu: call gup
        ld a,(hl) : cp T_TDZ
        jp z,unbound
        rst 18h
        jp push
op_putu: call gup
        jp putx

; Everything on the stack below address DE goes. DE and BC stay.
unwind: ld (limit),de
uw_1:   ld hl,(open) : ld a,h : or l
        j z,uw_2
        push hl
        ld a,7 : rst 28h : rst 10h
        ld de,(limit) : rst 20h
        j nc,uw_3
        ld a,(hl) : inc hl : ld e,(hl) : inc hl : ld d,(hl)
        pop hl
        push bc
        ld bc,9 : add hl,bc
        ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        ld bc,-6 : add hl,bc
        ld e,(hl) : ld (hl),0 : inc hl
        ld d,(hl) : ld (hl),0 : inc hl
        ld (hl),0 : inc hl : ld (hl),0
        ld (open),de
        pop bc
        j uw_1
uw_3:   pop hl
uw_2:   ld de,(limit)
        ld hl,(handler) : ld a,h : or l
        ret z
        rst 20h
        ret nc
        inc hl : rst 10h : ld (handler),hl
        j uw_2

; HL = the object for the variable at address DE of the stack.
openup: ld (want),de
        call ou_find
        ret z
        ld a,K_UP : ld (akind),a
        ld hl,12 : call alloc
        push hl
        ld a,7 : rst 28h
        ld de,(want)
        ld (hl),e : inc hl : ld (hl),d : inc hl : ld (hl),0
        call ou_find
        ex de,hl                ; DE: the one behind it; BC: where the address goes
        pop hl : push hl
        ld a,l : ld (bc),a : inc bc : ld a,h : ld (bc),a
        ld a,5 : rst 28h
        ld (hl),e : inc hl : ld (hl),d
        pop hl
        ret
ou_find: ld bc,open             ; Z = 1: HL is it; else it goes before HL
        ld hl,(open)
ou_1:   ld a,h : or l
        j z,ou_no
        push hl
        ld a,7 : rst 28h : rst 10h
        ld de,(want) : rst 20h
        pop hl
        ret z
        j nc,ou_no
        ld a,5 : rst 28h
        ld c,l : ld b,h
        rst 10h
        j ou_1
ou_no:  or 1
        ret

; A function: how far back its bytecode is, parameters, how many variables of
; the function around it it uses, how many default values, and which variables:
; below 80h one that the function around it has from outside itself, from 80h on
; its own. A tuple with the default values is on the stack, if there are any.
op_func: call enter
        ld hl,(ip) : inc hl : inc hl : inc hl
        ld a,(hl) : ld (capn),a
        inc hl
        ld b,(hl)
        ld e,a : ld d,0
        ld a,b : ld (capi),a : or a
        j z,of_0
        inc de
of_0:   ld a,K_FUNC : ld (akind),a
        ld hl,FSIZE : add hl,de : add hl,de
        call alloc
        push hl
        ld a,5 : rst 28h
        ld de,(code)
        ld (hl),e : inc hl : ld (hl),d : inc hl
        push hl
        ld hl,(ip) : or a : sbc hl,de
        ld de,(ip) : ex de,hl
        ld c,(hl) : inc hl : ld b,(hl) : inc hl
        ex de,hl
        or a : sbc hl,bc
        ld c,l : ld b,h
        pop hl
        ld (hl),c : inc hl : ld (hl),b : inc hl
        ld a,(de) : ld (hl),a : inc hl
        ld a,(capi) : ld (hl),a : inc hl
        ld a,(capn) : or a
        j z,of_2
        ld b,a
of_1:   ld (hl),0 : inc hl : ld (hl),0 : inc hl
        djnz of_1
of_2:   ld a,(capi) : or a
        j z,of_5
        ex de,hl
        ld hl,4 : add hl,sp
        rst 10h
        ex de,hl
        ld (hl),e : inc hl : ld (hl),d
        pop hl : pop de : pop de
        j of_6
of_5:   pop hl
of_6:   push hl
        ld a,T_FUN : push af
        ld (vsp),sp             ; the function is on the stack now
        ld hl,(ip) : ld de,5 : add hl,de : ld (ip),hl
        ld a,FSIZE : ld (capi),a
of_3:   ld a,(capn) : or a
        jp z,nextm
        dec a : ld (capn),a
        ld hl,(ip) : ld a,(hl) : inc hl : ld (ip),hl
        bit 0,a                 ; slots are even, places in a function odd
        j nz,of_up
        cp 4                    ; this, in JavaScript
        jp z,of_this
        ld e,a : ld d,255
        ld hl,(fp) : add hl,de : ex de,hl
        call openup
of_4:   ex de,hl
        ld hl,(vsp) : inc hl : inc hl : rst 10h
        ld a,(capi) : rst 28h
        ld (hl),e : inc hl : ld (hl),d
        ld hl,capi : inc (hl) : inc (hl)
        j of_3
of_up:  ld hl,(fp) : inc hl : ld e,(hl) : inc hl : ld d,(hl)
        ex de,hl
        rst 28h : rst 10h
        j of_4
