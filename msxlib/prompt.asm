; Lines from the keyboard and from a file, for Python and JavaScript.

mkchars: ld hl,chartab : ld c,0  ; makes the strings of one character
mn_1:   ld e,l : ld d,h
        ld (hl),HEAD+1 : inc hl : ld (hl),0 : inc hl
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld (hl),K_STR : inc hl : ld (hl),c : inc hl
        inc c
        j nz,mn_1
        ld (hp),hl
        ret

fgetline: ld hl,lbuf : ld b,250 ; a line of the file to lbuf. C = 1: no more
        call fgetc
        ret c
        j fl_2
fl_1:   call fgetc
        j c,fl_3
fl_2:   cp 10
        j z,fl_3
        cp 13
        j z,fl_1
        cp 9
        j nz,fl_4
        ld a,' '                ; a tab: 8
        ld (hl),a : inc hl : ld (hl),a : inc hl : ld (hl),a : inc hl
        ld (hl),a : inc hl : ld (hl),a : inc hl : ld (hl),a : inc hl
        ld (hl),a : inc hl
        ld a,b : sub 7 : ld b,a
        j c,fl_5
        ld a,' '
fl_4:   ld (hl),a : inc hl
        djnz fl_1
fl_5:   ld sp,STACK
        ld hl,e_line
        jp er_msg
fl_3:   ld (hl),0
        or a : ret

; Runs the function at fn: what has just been compiled.
execute: ld sp,STACK
        ld hl,(fn) : push hl
        ld a,T_FUN : push af
        ld hl,1 : add hl,sp : ld (fp),hl
        ld hl,(fn)
        ld de,5 : add hl,de
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        ld (code),de
        rst 10h : add hl,de
        ld c,l : ld b,h
        jp next

; Adds the line at HL to the text, with an end of line. C = 1: no room. The
; prompt goes, if the cursor was moved to an older line.
addline: ld de,t_prompt : call skipp
        ld de,t_more : call skipp
        ex de,hl
        ld hl,(textlen) : ld bc,text : add hl,bc
        xor a : ld (lastlen),a
al_1:   ld bc,textend-4 : or a : sbc hl,bc : add hl,bc
        ccf : ret c
        ld a,(de) : inc de
        or a
        j z,al_2
        cp ' '+1
        j c,al_3
        ld (lastlen),a
al_3:   ld (hl),a : inc hl
        j al_1
al_2:   ld (hl),10 : inc hl : ld (hl),0
        ld de,text : sbc hl,de : ld (textlen),hl
        or a : ret
skipp:  push hl                 ; HL behind the text at DE, if that is there
sk_p1:  ld a,(de) : or a
        j z,sk_p3
        cp (hl)
        j nz,sk_p2
        inc de : inc hl
        j sk_p1
sk_p3:  pop de : ret
sk_p2:  pop hl : ret
