; try, for Python and JavaScript. Where one starts, three entries go on the stack:
; the last try before it, where to go on, and fp. handler is where they are.
op_try: ld hl,(fp) : push hl
        ld a,T_FRAME : push af
        ld l,c : ld h,b
        ld e,(hl) : inc hl : ld d,(hl) : dec hl
        add hl,de
        ld de,(code) : or a : sbc hl,de
        push hl
        ld a,T_FRAME : push af
        ld hl,(handler) : push hl
        push af
        ld hl,1 : add hl,sp : ld (handler),hl
        jp skip2
op_endtry: ld hl,(handler) : inc hl : rst 10h : ld (handler),hl
        ld a,12
        jp popb

; Leaves everything until the last try, which is over then, and goes on there.
land:   pop ix
        ld hl,(handler)
        ld a,5 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl) : ld (ltgt),de
        ld a,3 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl) : ld (fp),de
        inc hl : ex de,hl       ; DE = behind the three
        call unwind
        ex de,hl : ld sp,hl
        ld hl,(fp) : inc hl : rst 10h
        ld a,5 : rst 28h : rst 10h
        ld (code),hl
        ld de,(ltgt) : add hl,de : ld (ip),hl
        jp (ix)

op_gosub: ld l,c : ld h,b       ; to a finally, and back
        inc hl : inc hl
        ld de,(code) : or a : sbc hl,de
        push hl
        ld a,T_FRAME : push af
        jp op_jmp
op_retsub: pop af : pop hl
        ld de,(code) : add hl,de
        ld c,l : ld b,h
        jp next
