; ---------------------------------------------------------------------- files
; Opens the file with name HL, B characters. C = 1: there is no such file.
fopen:  push hl : push bc
        ld hl,fcb : ld b,37
fo_1:   ld (hl),0 : inc hl : djnz fo_1
        ld hl,fcb+1 : ld b,11
fo_2:   ld (hl),' ' : inc hl : djnz fo_2
        pop bc : pop hl
        ld a,b : cp 3
        j c,fo_3
        inc hl : ld a,(hl) : dec hl
        cp ':'                  ; B:
        j nz,fo_3
        ld a,(hl) : and 15 : ld (fcb),a
        inc hl : inc hl : dec b : dec b
fo_3:   ld de,fcb+1 : ld c,8
fo_4:   ld a,b : or a
        j z,fo_7
        dec b
        ld a,(hl) : inc hl
        cp '.'
        j z,fo_6
        cp 'a'
        j c,fo_5
        cp 'z'+1
        j nc,fo_5
        and 0DFh
fo_5:   ld (de),a
        dec c
        j m,fo_no               ; too long
        inc de
        j fo_4
fo_6:   ld de,fcb+9 : ld c,3
        j fo_4
fo_7:   ld de,fcb : ld c,0Fh
        call bdos
        ret c
        or a
        j nz,fo_no
        ld hl,1 : ld (fcb+14),hl
        dec hl : ld (fcb+33),hl : ld (fcb+35),hl
        ld (fleft),hl
        ret
fo_no:  scf : ret

; A = the next character of the file. C = 1: there are no more.
fgetc:  push hl
        ld hl,(fleft) : ld a,h : or l
        j nz,fg_1
        push de : push bc
        ld de,fbuf : ld c,1Ah : call bdos
        ld de,fcb : ld hl,128 : ld c,27h : call bdos
        pop bc : pop de
        j c,fg_no
        ld a,h : or l
        j z,fg_no
        ld (fleft),hl
        ld hl,fbuf : ld (fnext),hl
fg_1:   ld hl,(fleft) : dec hl : ld (fleft),hl
        ld hl,(fnext) : ld a,(hl) : inc hl : ld (fnext),hl
        pop hl
        cp 26                   ; ^Z: the end of a text
        scf
        ret z
        or a
        ret
fg_no:  pop hl : scf : ret
        var fcb, 37
        var fbuf, 128
        var fleft, 2
        var fnext, 2
