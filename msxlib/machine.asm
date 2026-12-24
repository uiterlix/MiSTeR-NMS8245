; Functions for the machine itself: screen, sound, keys, memory, files. Python and
; JavaScript have the same ones.

        db 00h
n_exit: jp leave

        db 00h
n_cls:  call CLS
        jp retnone
        db 22h
n_locate: ld a,1 : call nr_arg : ld b,e : push bc
        ld a,2 : call nr_arg
        pop bc : ld c,e
        ld a,(SCRMOD) : cp 2
        j nc,lc_gr
        ld h,b : ld l,c : inc h : inc l
        call POSIT
        jp retnone
lc_gr:  ld l,b : ld h,0 : ld (GRPACX),hl ; on a picture: dots
        ld l,c : ld (GRPACY),hl
        jp retnone
        db 11h
n_screen: ld a,1 : call nr_arg
        ld a,e : cp 9
        jp nc,or_bad
        or a
        j nz,sr_g
        call screen0
        jp retnone
sr_g:   call CHGMOD
        jp retnone
        db 13h
n_color: ld a,1 : call nr_arg : ld a,e : ld (FORCLR),a
        ld a,(argc) : cp 2
        j c,cr_x
        ld a,2 : call nr_arg : ld a,e : ld (BAKCLR),a : ld (BDRCLR),a
        ld a,(argc) : cp 3
        j c,cr_x
        call nr_arg : ld a,e : ld (BDRCLR),a
cr_x:   ld a,(SCRMOD)
        call CHGCLR
        jp retnone

        db 23h
n_plot: ld a,3 : call colour
        call corner
        call drawdot
        jp retnone
        db 45h
n_line: call corners
        call drawline
        jp retnone
        db 45h
n_box:  call corners
        call drawbox
        jp retnone
colour: ld hl,argc : cp (hl)    ; value A if it is there, or the text's colour
        ld a,(FORCLR) : ld e,a
        ld a,(hl)
        call z,nr_arg
        ld a,e : ld (vc+12),a
        ret
corners: ld a,5 : call colour
        ld a,3 : ld de,vc+8 : call vc_arg
        ld a,4 : ld de,vc+10 : call vc_arg
corner: ld a,1 : ld de,vc+4 : call vc_arg
        ld a,2 : ld de,vc+6
vc_arg: push de                 ; value A to DE
        call nr_arg
        pop hl
        ld (hl),e : inc hl : ld (hl),d
        ret

; sound(channel, pitch in Hz, volume)
        db 23h
n_sound: ld a,1 : call nr_arg
        ld a,e : cp 3
        jp nc,or_bad
        ld (argi),a
        ld a,(argc) : cp 3
        ld e,10
        call z,nr_arg
        push de
        ld a,2 : call nr_arg
        pop bc
        ld a,(argi)
        call tone
        jp retnone
        db 00h
n_beep: ld ix,00C0h
        call bios
        jp retnone
        db 12h
n_psg:  ld a,(argc) : dec a
        j z,ps_1
        ld a,2 : call nr_arg : push de
        ld a,1 : call nr_arg
        ld a,e : pop de
        cp 14
        jp nc,or_bad
        call WRTPSG
        jp retnone
ps_1:   ld a,1 : call nr_arg
        ld a,e : and 15
        call RDPSG
byte:   ld l,a : ld h,0
        xor a
        ret

        db 00h
n_key:  call CHSNS              ; the key that is pressed, or ''
        jp z,n_str0
        call CHGET
        jp onechar
        db 11h
n_stick: ld a,1 : call nr_arg
        ld a,e
        call GTSTCK
        j byte
        db 11h
n_trig: ld a,1 : call nr_arg
        ld a,e
        call GTTRIG
        or a
        ld hl,0
        ld a,T_BOOL
        ret z
        inc hl
        ret
        db 00h
n_ticks: ld hl,(JIFFY) : res 7,h ; 50 every second
        xor a
        ret
        db 11h
n_sleep: ld a,1 : call nr_arg   ; so many thousandths of a second, 20 at a time
        bit 7,d
        jp nz,retnone
        ld hl,10 : add hl,de : ex de,hl
        ld hl,20 : call udiv
        ld hl,(JIFFY) : add hl,de ; until then
sl_a:   ld a,(INTFLG) : or a
        j z,sl_b
        call stopped
        jp nz,dobreak
sl_b:   ld de,(JIFFY)
        push hl
        or a : sbc hl,de
        ld a,h : or l
        pop hl
        jp z,retnone
        j sl_a

        db 11h
n_peek: ld a,1 : call wide
        ld a,(de)
        j byte
        db 22h
n_poke: ld a,2 : call nr_arg : push de
        ld a,1 : call wide
        pop hl
        ld a,l : ld (de),a
        jp retnone
        db 11h
n_vpeek: ld a,1 : call wide
        ex de,hl
        call NRDVRM
        j byte
        db 22h
n_vpoke: ld a,2 : call nr_arg : push de
        ld a,1 : call wide
        ex de,hl
        pop de : ld a,e
        call NWRVRM
        jp retnone
; ---------------------------------------------------------------------- files
; run('NAME.PY'): when the prompt would come back, the lines of that file come
; instead of the keyboard's.
        db 11h
n_run:  ld a,1 : call strarg
        call body
        ld b,c
        ld a,(H_PHYD) : cp 0C9h
        ld a,b
        j z,ru_no
        call fopen
        j c,ru_no
        xor a : ld (haveln),a
        inc a : ld (running),a
        ld de,STACK             ; nothing after it is done
        call unwind
        jp rp_next
ru_no:  ld hl,e_file
        jp error

        db 01h
n_files: ld a,(argc) : or a     ; the names on the disk, or like files('*.PY')
        ld hl,n_all8 : ld b,3
        j z,fs_1
        ld a,1 : call strarg
        call body : ld b,c
fs_1:   push hl : push bc
        call newr1
        pop bc : pop hl
        call pattern
        ld c,11h
fs_2:   push bc
        ld de,fbuf : ld c,1Ah : call bdos
        pop bc
        ld de,fcb : call bdos
        ld hl,e_io
        jp c,error
        or a
        j nz,fs_x
        ld hl,fs_3
        call build
        call setr2
        ld hl,r1 : ld (oslot),hl
        call append
        ld c,12h
        j fs_2
fs_x:   ld a,(r1) : ld hl,(r1+1)
        ret
fs_3:   ld hl,fbuf+1 : ld b,8
        call fs_4
        ld a,(hl) : cp ' '
        ret z
        ld a,'.' : call outc
        ld b,3
fs_4:   ld a,(hl) : inc hl
        cp ' '
        call nz,outc
        djnz fs_4
        ret
pattern: ld de,fcb : xor a : ld (de),a : inc de ; the name HL, B, * as well
        ld c,8 : call pt_1
        ld c,3
pt_1:   ld a,b : or a
        j z,pt_sp
        ld a,(hl)
        inc hl : dec b
        cp '.'
        j z,pt_sp
        cp '*'
        j z,pt_st
        cp 'a'
        j c,pt_2
        and 0DFh
pt_2:   ld (de),a : inc de
        dec c
        j nz,pt_1
        ld a,b : or a
        ret z
        ld a,(hl) : cp '.'
        ret nz
        inc hl : dec b
        ret
pt_sp:  ld a,' '
        j pt_3
pt_st:  ld a,b : or a
        j z,pt_4
        inc hl : dec b          ; the point behind it
pt_4:   ld a,'?'
pt_3:   ld (de),a : inc de
        dec c
        j nz,pt_3
        ret
n_all8: db "*.*"

; DE = DE / HL, HL = what is left, without signs. BC goes.
udiv:   ld c,l : ld b,h
        ld hl,0
        ld a,d : ld d,e : ld e,a ; DE turned round: E is the high byte
        ld a,16
ud_1:   sla d : rl e            ; the next bit out of E
        adc hl,hl
        j c,ud_2
        sbc hl,bc
        j nc,ud_3
        add hl,bc
        dec a
        j nz,ud_1
        j ud_4
ud_2:   or a : sbc hl,bc
ud_3:   inc d
        dec a
        j nz,ud_1
ud_4:   ld a,d : ld d,e : ld e,a
        ret
