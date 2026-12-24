; Whole numbers of any size, at most 250 bytes. A number that fits in 16 bits
; never stays here: norm makes it an ordinary one. Both values are on the stack
; at vsp, the second one on top, and the answer comes instead of them.

; HL = the bytes of the number at HL, the lowest first, A = how many, B = 1: it is
; below 0. DE: two bytes for an ordinary number.
load:   ld a,(hl) : cp T_BIG
        j z,ld_big
        inc hl : ld c,(hl) : inc hl : ld b,(hl)
        xor a
        bit 7,b
        j z,ld_2
        sub c : ld c,a : sbc a,a : sub b : ld b,a
        ld a,1
ld_2:   ld l,e : ld h,d
        ld (hl),c : inc hl : ld (hl),b
        ex de,hl
        ld b,a : ld a,2
        ret
ld_big: inc hl : rst 10h
        ld a,(hl) : sub HEAD+1
        ld de,HEAD : add hl,de
        ld b,(hl) : inc hl
        ret
loadab: ld hl,(pa) : ld de,bufa ; the two numbers at pa and pb
        call load
        ld (na),a : ld a,b : ld (sa),a : ld (xa),hl
        ld hl,(pb) : ld de,bufb
        call load
        ld (nb),a : ld a,b : ld (sb),a : ld (xb),hl
        ret

; The two values on the stack, which must be numbers. If one is a fraction, on
; to IX.
bigs:   ld hl,(vsp) : inc hl : ld (pb),hl
        ld a,(hl) : ld d,a
        call isnum
        j c,bg_1
        j nz,bg_bad
bg_1:   ld a,4 : rst 28h : ld (pa),hl
        ld a,(hl) : ld e,a
        call isnum
        j c,bg_2
        j nz,bg_bad
bg_2:   ld a,T_FLT : cp d
        j z,bg_f
        cp e
        j nz,loadab
bg_f:   pop hl
        jp (ix)
bg_bad: ld hl,e_type
        jp error

; ro = a new number of A bytes, all 0; the numbers may have moved.
newbig: ld (nr),a
        cp 251
        j nc,bg_big
        ld l,a : ld h,0
        ld de,HEAD+1 : add hl,de
        xor a : ld (akind),a
        call alloc
        ld (ro),hl
        ld de,HEAD+1 : add hl,de
        ld (sptr),hl
        ld a,(nr) : ld b,a
nb_1:   ld (hl),0 : inc hl : djnz nb_1
        j loadab
bg_big: ld hl,e_big
        jp error

; The number ro with sign sr as a value: A, HL. It is the last thing in the heap.
norm:   ld hl,(sptr)
        ld a,(nr) : ld b,a
        rst 28h
nm_1:   dec hl
        ld a,(hl) : or a
        j nz,nm_2
        djnz nm_1
        ld hl,(ro) : ld (hp),hl
        ld hl,0
        xor a
        ret
nm_2:   ld c,a                  ; B bytes, C the highest one
        ld a,b
        cp 3
        j nc,nm_big
        dec a
        ld hl,(sptr) : ld e,(hl)
        j nz,nm_3
        ld c,0
nm_3:   ld d,c
        ld a,(sr) : or a
        j z,nm_4
        call negde
        bit 7,d
        j z,nm_big              ; -32768 fits too
        j nm_5
nm_4:   bit 7,d
        j nz,nm_big
nm_5:   ld hl,(ro) : ld (hp),hl
        ex de,hl
        xor a
        ret
nm_big: ld c,b : ld b,0
        ld hl,HEAD+1 : add hl,bc
        ex de,hl
        ld hl,(ro)
        ld (hl),e : inc hl : ld (hl),d : dec hl
        push hl
        add hl,de : ld (hp),hl
        pop hl : push hl
        ld a,HEAD : rst 28h
        ld a,(sr) : ld (hl),a
        pop hl
        ld a,T_BIG
        ret

bigsub: ld ix,fsub
        call bigs
        ld a,1
        j ba_0
bigadd: ld ix,fadd
        call bigs
        xor a
ba_0:   ld (bmod),a
        ld a,(nb) : ld b,a
        ld a,(na) : cp b
        j nc,ba_1
        ld a,b
ba_1:   inc a
        call newbig
        ld a,(sa) : ld (sr),a
        ld hl,(xa) : ld de,(sptr) ; the first number
        ld a,(na) : ld c,a : ld b,0
        ldir
        ld hl,(xb) : ld de,(sptr) ; plus or minus the second one
        ld a,(nb) : ld b,a
        ld a,(nr) : sub b : ld c,a
        push bc
        ld a,(bmod) : ld b,a
        ld a,(sb) : xor b : ld b,a
        ld a,(sa) : cp b
        pop bc
        j nz,bs_0
        or a
ba_2:   ld a,(de) : adc a,(hl) : ld (de),a
        inc hl : inc de : djnz ba_2
        ld b,c
ba_3:   ld a,(de) : adc a,0 : ld (de),a
        inc de : djnz ba_3
ba_end: call norm
        jp two1
bs_0:   or a
bs_1:   ld a,(de) : sbc a,(hl) : ld (de),a
        inc hl : inc de : djnz bs_1
        ld b,c
bs_2:   ld a,(de) : sbc a,0 : ld (de),a
        inc de : djnz bs_2
        j nc,ba_end
        ld a,(sr) : xor 1 : ld (sr),a ; below 0: the other sign
        ld hl,(sptr) : ld a,(nr) : ld b,a
        call negate
        j ba_end
negate: or a                    ; the B bytes at HL become 0 - that
nx_1:   ld a,0 : sbc a,(hl) : ld (hl),a
        inc hl : djnz nx_1
        ret

bigmul: ld ix,fmul
        call bigs
        ld a,(nb) : ld b,a
        ld a,(na) : add a,b
        j c,bg_big
        call newbig
        ld a,(sb) : ld b,a
        ld a,(sa) : xor b : ld (sr),a
        ld ix,(sptr)
        ld hl,(xa)
        ld a,(na) : ld b,a
mb_1:   push bc : push hl : push ix ; every byte of the first one
        ld a,(hl) : or a
        j z,mb_5
        ld (digit),a
        ld de,(xb)
        ld a,(nb) : ld b,a
        ld c,0
mb_2:   push bc
        ld a,(de) : inc de : push de
        ld e,a : ld d,0
        ld a,(digit)
        ld hl,0 : ld b,8
mb_3:   add hl,hl : rlca
        j nc,mb_4
        add hl,de
mb_4:   djnz mb_3
        add hl,bc
        ld a,(ix+0) : add a,l : ld (ix+0),a
        ld a,h : adc a,0
        inc ix
        pop de : pop bc
        ld c,a
        djnz mb_2
        ld (ix+0),c
mb_5:   pop ix : pop hl : pop bc
        inc ix : inc hl
        djnz mb_1
        j ba_end

; The answer starts as the first number, with nb + 1 bytes for what is left
; behind it. All of it moves left bit by bit, and out of the first part come
; the bits of the answer.
bigdiv: ld ix,fdiv
        call bigs
        xor a
        j bd_0
bigmod: ld ix,fmod
        call bigs
        ld a,1
bd_0:   ld (bmod),a
        ld hl,(xb) : ld a,(nb) : cp 2
        j nz,bd_a
        inc hl : ld a,(hl) : or a
        j nz,bd_a
        dec hl : or (hl)
        jp z,dv_0
        jp bd_byte
bd_a:   ld a,(nb) : ld b,a
        ld a,(na) : add a,b
        jp c,bg_big
        cp 250
        jp nc,bg_big
        inc a
        call newbig
        ld hl,(xa) : ld de,(sptr)
        ld a,(na) : ld c,a : ld b,0
        ldir
        ld (rfrom),de           ; what is left
        ld a,(na) : ld l,a : ld h,0
        add hl,hl : add hl,hl : add hl,hl
bdv_1:   push hl                 ; one bit
        ld hl,(sptr) : ld a,(nr) : ld b,a
        or a
bd_2:   rl (hl) : inc hl : djnz bd_2
        call bd_sub             ; does it fit?
        j c,bd_3
        ld hl,(sptr) : inc (hl)
        j bd_4
bd_3:   call bd_add
bd_4:   pop hl : dec hl
        ld a,h : or l
        j nz,bdv_1
        ld a,(sb) : ld (sr),a : ld b,a
        ld a,(sa) : cp b
        j z,bd_x
        ld hl,(rfrom)           ; different signs: down, unless nothing is left
        ld a,(nb) : ld b,a
        xor a
bd_5:   or (hl) : inc hl : djnz bd_5
        j z,bd_x
        call bd_sub             ; what is left is second number - that
        ld hl,(rfrom)
        ld a,(nb) : inc a : ld b,a
        call negate
        ld hl,(sptr)
        ld a,(na) : ld b,a
bd_7:   inc (hl)
        j nz,bd_x
        inc hl : djnz bd_7
bd_x:   ld a,(bmod) : or a
        j nz,bd_r
bd_q:   ld a,(sb) : ld b,a
        ld a,(sa) : xor b : ld (sr),a
        ld a,(na) : ld (nr),a
        jp ba_end
bd_r:   ld hl,(rfrom) : ld de,(sptr)
        ld a,(nb) : ld (nr),a
        ld c,a : ld b,0
        ldir
        jp ba_end
bd_sub: ld hl,(xb) : ld de,(rfrom) ; what is left - the second number
        ld a,(nb) : ld b,a
        or a
bx_1:   ld a,(de) : sbc a,(hl) : ld (de),a
        inc hl : inc de : djnz bx_1
        ld a,(de) : sbc a,0 : ld (de),a
        ret
bd_add: ld hl,(xb) : ld de,(rfrom)
        ld a,(nb) : ld b,a
        or a
bx_2:   ld a,(de) : adc a,(hl) : ld (de),a
        inc hl : inc de : djnz bx_2
        ld a,(de) : adc a,0 : ld (de),a
        ret

; By a number of one byte.
bd_byte: ld a,(na) : inc a
        jp c,bg_big
        call newbig
        ld hl,(xa) : ld de,(sptr)
        ld a,(na) : ld c,a : ld b,0
        ldir
        ex de,hl                ; behind the highest byte
        ld de,(xb) : ld a,(de) : ld e,a
        ld a,(na)
        call divbyte            ; D = what is left
        ld a,(sb) : ld (sr),a : ld b,a
        ld a,(sa) : cp b
        j z,by_x
        ld a,d : or a
        j z,by_x
        ld a,e : sub d : ld d,a
        ld hl,(sptr)
by_1:   inc (hl)
        j nz,by_x
        inc hl
        j by_1
by_x:   ld a,(bmod) : or a
        j z,by_q
        ld hl,(sptr) : ld (hl),d
        ld a,1 : ld (nr),a
        jp ba_end
by_q:   ld a,(nr) : ld (na),a
        jp bd_q

; Divides the A bytes that end before HL by E; D = what is left. BC goes.
divbyte: ld c,a
        xor a
db_1:   dec hl
        ld d,(hl)
        ld b,8
db_2:   sla d : rla
        j c,db_3
        cp e
        j c,db_4
db_3:   sub e
        inc d
db_4:   djnz db_2
        ld (hl),d
        dec c
        j nz,db_1
        ld d,a
        ret

; A, HL = the number in the slen digits at sptr, below 0 if neg is not 0. When
; the program is not being compiled they are in a string, which may move: they
; are copied first.
decimal: ld hl,(slen) : ld de,600 : rst 20h
        jp nc,bg_big
        ld a,(neg) : ld (sr),a
        ld a,(comp) : or a
        j nz,dc_1
        ld hl,(sptr) : ld de,ctab : ld (sptr),de
        ld bc,(slen)
        ldir
dc_1:   ld hl,(sptr) : ld (ent),hl
        ld hl,(slen)            ; half a byte for a digit is enough
        srl h : rr l
        ld de,HEAD+3 : add hl,de
        xor a : ld (akind),a
        call alloc
        ld (ro),hl
        ld de,HEAD+1 : add hl,de
        ld (sptr),hl
        ld (hl),0
        ld c,1                  ; so many bytes until now
        ld de,(ent)
dc_2:   ld a,(de) : inc de
        push de
        sub '0' : ld e,a : ld d,0
        ld hl,(sptr)
        ld b,c
dc_3:   push hl : ld a,(hl)     ; times 10
        ld l,a : ld h,0
        push de
        ld e,l : ld d,h
        add hl,hl : add hl,hl : add hl,de : add hl,hl
        pop de
        add hl,de
        ld a,l : ld e,h
        pop hl
        ld (hl),a : inc hl
        djnz dc_3
        ld a,e : or a
        j z,dc_4
        ld (hl),a : inc c
        ld a,c : cp 251
        jp nc,bg_big
dc_4:   pop de
        ld hl,(slen) : dec hl : ld (slen),hl
        ld a,h : or l
        j nz,dc_2
        ld a,c : ld (nr),a
        jp norm
