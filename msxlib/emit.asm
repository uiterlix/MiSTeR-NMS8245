; Writing bytecode, and the variables of a program, for the compilers of Python and
; JavaScript.

; fn = a function with the bytecode that was written. C = 0.
mkcode: ld hl,(cp1) : ld de,(cp0) ; the function, and its code behind it
        or a : sbc hl,de
        ld c,l : ld b,h
        ld hl,(hp) : ld (fn),hl
        ld de,FSIZE
        ld (hl),e : inc hl : ld (hl),d : inc hl
        inc hl : inc hl
        ld (hl),K_FUNC : inc hl
        ex de,hl : ld hl,(hp) : ld a,FSIZE : rst 28h : ex de,hl ; DE the code object
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld (hl),HEAD : inc hl : ld (hl),0 : inc hl
        ld (hl),0 : inc hl : ld (hl),0
        ld hl,HEAD : add hl,bc
        ex de,hl
        ld (hl),e : inc hl : ld (hl),d : inc hl
        inc hl : inc hl
        ld (hl),K_CODE : inc hl
        ex de,hl
        ld hl,(cp0)
        ldir
        ld (hp),de
        xor a : ld (comp),a
        ret

; ---------------------------------------------------------------- bytecode
; These leave BC, DE and HL alone, but for emitj.
emit:   push hl : push de       ; A
        ld hl,(cp1) : ld (hl),a : inc hl : ld (cp1),hl
        ld de,(cend) : rst 20h
        jp nc,co_mem
        pop de : pop hl
        ret
emit2:  call emit               ; A and E
        ld a,e
        j emit
emitw:  call emit               ; A and the word HL
        ld a,l : call emit
        ld a,h
        j emit
emitj:  ld hl,0                 ; A and a place for a jump: HL
        call emitw
        ld hl,(cp1) : dec hl : dec hl
        ret

; Makes the jump at HL go here, to target, or a whole list of them.
here:   push hl
        ld hl,(cp1) : ld (target),hl
        pop hl
        ret
patch:  call here
patchto: push de
        ex de,hl
        ld hl,(target) : or a : sbc hl,de
        ex de,hl
        ld (hl),e : inc hl : ld (hl),d
        pop de
        ret
patchall: ld a,h : or l         ; the list HL, to target
        ret z
        ld e,(hl) : inc hl : ld d,(hl) : dec hl
        call patchto
        ex de,hl
        j patchall


; --------------------------------------------------------------- variables
slotop: add a,a : add a,a       ; E = the operand for slot A
        ld e,a : xor a : sub e : ld e,a
        ret
addcap: ld a,3 : rst 28h        ; what ldesc says, among the variables of level HL
        push hl
        ld b,(hl)
        ld a,4 : rst 28h
        ld c,0
        inc b
ac_a:   dec b
        j z,ac_new
        ld a,(ldesc) : cp (hl)
        j z,ac_b
        inc hl : inc c
        j ac_a
ac_new: ld a,c : cp CAPS
        jp nc,nl_many
        ld a,(ldesc) : ld (hl),a
        pop hl : inc (hl) : push hl
ac_b:   pop hl
        ld a,c : add a,a : add a,FSIZE : ld (ldesc),a
        ret

sameword: ld a,(tlen) : ld b,a  ; Z = 1: tlen characters at HL are the name
        ld de,(tstart)
sw_1:   ld a,(de) : cp (hl)
        ret nz
        inc hl : inc de : djnz sw_1
        ret

; The global variable with that name, which is made if need be.
global: ld a,2 : ld (lvk),a
        ld hl,(globals)
go_1x:  ld a,h : or l
        j z,go_new
        push hl
        inc hl : ld a,(hl) : dec hl : or a
        j nz,go_2x
        ld a,(tlen) : add a,CNAME : cp (hl)
        j nz,go_2x
        ld a,CNAME : rst 28h
        call sameword
        j nz,go_2x
        pop hl : ld (lva),hl
        ret
go_2x:  pop hl
        ld a,5 : rst 28h : rst 10h
        j go_1x
go_new: ld a,K_CELL : ld (akind),a
        ld a,(tlen) : add a,CNAME : ld l,a : ld h,0
        call alloc
        ld (lva),hl
        push hl
        ld de,(globals) : ld (globals),hl
        ld a,5 : rst 28h
        ld (hl),e : inc hl : ld (hl),d
        ld a,CNAME-6 : rst 28h
        ex de,hl
        ld hl,(tstart)
        ld a,(tlen) : ld c,a : ld b,0
        ldir
        pop hl
        jp cellinit
