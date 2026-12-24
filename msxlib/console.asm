; Screen and keyboard, shared by the languages.

putc:   push hl : push af                ; the character A on the screen; all registers stay
        ld a,(SCRMOD) : cp 2
        jr nc,pc_gr
        pop af : push af
        cp 10
        jr nz,pc_1
        ld a,13 : call CHPUT
        ld a,10
pc_1:   call CHPUT
        pop af : pop hl : ret
pc_gr:  pop af : push af         ; on a picture
        cp 10
        jr z,pc_2
        cp 12
        jr z,pc_3
        call GRPPRT
        pop af : pop hl : ret
pc_2:   ld hl,0 : ld (GRPACX),hl
        ld hl,(GRPACY) : ld a,8 : rst 28h : ld (GRPACY),hl
        pop af : pop hl : ret
pc_3:   push de : push bc
        call CLS
        ld hl,0 : ld (GRPACX),hl : ld (GRPACY),hl
        pop bc : pop de
        pop af : pop hl : ret
newline: ld a,10
        j putc
puts:   ld a,(hl) : or a : ret z ; the text at HL, 0 behind it
        call putc
        inc hl
        j puts

screen0: xor a : ld (CNSDFG),a   ; text, without the function keys
        ld a,80 : ld (LINL40),a
        j INITXT
textmode: ld a,(SCRMOD) : cp 2 : ret c
        j INITXT

; HL = a line from the keyboard, 0 behind it. C = 1: CTRL+STOP. Only what is
; typed behind the cursor, or all of the line that the cursor was moved to.
readline: call textmode
        call INLIN
        push af
        xor a : ld (INTFLG),a
        pop af
        inc hl
        ret

; Has CTRL+STOP been pressed? Z = 0: yes. For when INTFLG is not 0.
stopped: ld a,(INTFLG) : cp 3
        ld a,0 : ld (INTFLG),a
        j z,sp_1
        xor a : ret
sp_1:   inc a : ret

; No sound.
quiet:  ld e,0
        ld a,8 : call WRTPSG
        ld a,9 : call WRTPSG
        ld a,10
        jp WRTPSG
