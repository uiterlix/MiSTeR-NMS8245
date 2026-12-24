; NMS 8245 save manager
;
; Runs in manager mode (rtl/savestate.sv, rtl/ssmgr.sv) after the state of
; the machine was taken into the staging area: the machine was reset, slot 0
; shows this program in 0000-3FFF and the BIOS in 4000-7FFF. No BIOS calls:
; the program sets up the VDP (40-column text) and reads the keyboard itself.
;
; Library (an image file mounted in the OSD), 512-byte sectors:
;   0       "NMS8245 SAVE LIBRARY", version
;   1-16    directory: 128 entries of 64 bytes
;           +0 used, +2 date "DD-MM-YY HH:MM", +16 name (32 characters)
;   32      the states: entry k at 32 + k * 514 (514 sectors each)
;
; Build: python3 -I tools/z80asm.py rtl/ssmgr/ssmgr.asm out.bin, then
; tools/mkssmgr.py makes rtl/ssmgr/ssmgr.hex (8 KB).
;
; This program is free software; you can redistribute it and/or modify it
; under the terms of the GNU General Public License as published by the Free
; Software Foundation; either version 2 of the License, or (at your option)
; any later version.

P_CMD   equ 40h
P_LBA   equ 41h
P_DATA  equ 44h
P_PTR   equ 45h
P_SIZE  equ 46h

C_READ  equ 1
C_WRITE equ 2
C_STORE equ 3
C_FETCH equ 4
C_RESUME equ 5

ROWS    equ 18          ; list rows on screen
LTOP    equ 3           ; first list row
NAMELEN equ 20          ; characters of the name shown and typed

K_UP    equ 1
K_DOWN  equ 2
K_LEFT  equ 3
K_RIGHT equ 4
K_BS    equ 8
K_RET   equ 13
K_ESC   equ 27

DIR     equ 0C000h      ; 16 directory sectors (8 KB)
VARS    equ 0E000h
keys    equ VARS        ; 9 rows, pressed = 1
prev    equ VARS+16
lastk   equ VARS+32     ; key held for repeat
rept    equ VARS+33     ; frames until it repeats
shift   equ VARS+34
cap     equ VARS+35     ; entries in the library
cur     equ VARS+36     ; selected entry
top     equ VARS+37     ; first entry shown
mounted equ VARS+38
secbuf  equ VARS+200h   ; first sector of a state
namebuf equ VARS+64     ; 32 characters + 0
datebuf equ VARS+112    ; 14 characters + 0

        org 0
        di
        ld a,0F0h               ; pages 0-1 slot 0, pages 2-3 slot 3
        out (0A8h),a
        ld a,0A0h               ; slot 3: pages 2-3 in 3-2 (RAM)
        ld (0FFFFh),a
        ld sp,0F000h
        call vdpinit
        xor a
        ld (lastk),a
        ld (cur),a
        ld (top),a
        ld hl,keys
        ld b,9
.clr:   ld (hl),0FFh            ; keys down at the start do not count
        inc hl
        djnz .clr

start:  call cls
        ld hl,title
        ld bc,0001h
        call print
        ld hl,line
        ld bc,0100h
        call print
        ld hl,help
        ld bc,1700h
        call print
        xor a
        ld (cap),a
        in a,(P_CMD)
        and 2
        ld (mounted),a
        jr nz,.lib
        ld hl,m_nolib
        call msg
.nolib: call getkey             ; wait for ESC or a library
        cp K_ESC
        jp z,resume
        in a,(P_CMD)
        and 2
        jr z,.nolib
        jr start
.lib:   ld hl,0
        ld a,C_READ
        call sector
        jp c,ioerr
        call rdbuf              ; to DIR (sector 0 is only checked)
        ld hl,DIR
        ld de,magic
        ld b,20
.chk:   ld a,(de)
        cp (hl)
        jr nz,.fmt
        inc hl
        inc de
        djnz .chk
        jr .ok
.fmt:   ld hl,m_format
        call msg
        call yesno
        jp nz,resume
        call format
        jp c,ioerr
.ok:    call capacity
        call loaddir
        jp c,ioerr
        xor a
        ld (cur),a
        ld (top),a
        ld hl,m_none
        call msg

loop:   call drawlist
        call getkey
        cp K_UP
        jr z,up
        cp K_DOWN
        jr z,down
        cp K_ESC
        jp z,resume
        cp K_RET
        jp z,doload
        and 0DFh                ; upper case
        cp "S"
        jp z,dosave
        cp "D"
        jp z,dodel
        jr loop

up:     ld a,(cur)
        or a
        jr z,loop
        dec a
        ld (cur),a
        ld hl,top
        cp (hl)
        jr nc,loop
        ld (hl),a
        jr loop

down:   ld a,(cap)
        ld b,a
        ld a,(cur)
        inc a
        cp b
        jr nc,loop
        ld (cur),a
        ld hl,top
        sub (hl)
        cp ROWS
        jr c,loop
        inc (hl)
        jr loop

; ----------------------------------------------------------------------------
; Commands
; ----------------------------------------------------------------------------
doload: call entry
        ld a,(hl)
        or a
        jp z,loop
        ld hl,m_loading
        call msg
        call datalba            ; is it a state? (the staging area is not
        ld a,C_READ             ; touched before that is known)
        call command
        jp c,ioerr
        ld hl,secbuf
        call rdbufhl
        ld hl,secbuf+8
        ld de,stmagic
        ld b,8
.chk:   ld a,(de)
        cp (hl)
        jr nz,badsave
        inc hl
        inc de
        djnz .chk
        ld a,C_FETCH            ; (the sector number is still there)
        call command
        jp c,ioerr
resume: ld a,C_RESUME
        out (P_CMD),a
.wait:  jr .wait                ; the machine is put back
badsave:
        ld hl,m_bad
        call msg
        jp loop

dosave: call entry
        ld a,(hl)
        or a
        jr z,.new
        ld hl,m_over
        call msg
        call yesno
        jp nz,loop
        call entry
        ld de,16
        add hl,de
        ld de,namebuf           ; start from the old name
        ld bc,32
        ldir
        jr .name
.new:   ld hl,namebuf
        ld b,32
.sp:    ld (hl)," "
        inc hl
        djnz .sp
.name:  xor a
        ld (namebuf+32),a
        call getname
        jp nz,loop
        ld hl,m_saving
        call msg
        call entry              ; empty until the state is there: a save that
        ld (hl),0               ; is broken off is not in the list
        call savedir
        jp c,ioerr
        call datalba
        ld a,C_STORE
        call command
        jp c,ioerr
        call getdate
        call entry
        ld (hl),1
        inc hl
        ld (hl),0
        inc hl
        ex de,hl
        ld hl,datebuf
        ld bc,14
        ldir
        ld hl,namebuf
        ld bc,32
        ldir
        call savedir
        jp c,ioerr
        ld hl,m_saved
        call msg
        jp loop

dodel:  call entry
        ld a,(hl)
        or a
        jp z,loop
        ld hl,m_del
        call msg
        call yesno
        jp nz,loop
        call entry
        ld (hl),0
        call savedir
        jp c,ioerr
        ld hl,m_deleted
        call msg
        jp loop

ioerr:  ld hl,m_error
        call msg
.k:     call getkey
        cp K_ESC
        jp z,resume
        jp start

; ----------------------------------------------------------------------------
; Library
; ----------------------------------------------------------------------------
; HL = sector, A = command: carry on error
sector: ld c,a
        ld a,l
        out (P_LBA),a
        ld a,h
        out (P_LBA+1),a
        xor a
        out (P_LBA+2),a
        ld a,c
command:
        out (P_CMD),a
.busy:  in a,(P_CMD)
        rra
        jr c,.busy
        in a,(P_CMD)
        and 4
        ret z
        scf
        ret

; the buffer to HL (512 bytes)
rdbuf:  ld hl,DIR
rdbufhl:
        out (P_PTR),a
        ld c,P_DATA
        ld b,0
        inir
        inir
        ret

; 512 bytes at HL to the buffer
wrbuf:  out (P_PTR),a
        ld c,P_DATA
        ld b,0
        otir
        otir
        ret

; write sector 0 (magic) and an empty directory
format: ld hl,DIR
        ld de,DIR+1
        ld bc,511
        ld (hl),0
        ldir
        ld hl,magic
        ld de,DIR
        ld bc,21
        ldir
        ld hl,DIR
        call wrbuf
        ld hl,0
        ld a,C_WRITE
        call sector
        ret c
        ld hl,DIR
        ld de,DIR+1
        ld bc,511
        ld (hl),0
        ldir
        ld b,16
        ld hl,1
.l:     push bc
        push hl
        ld hl,DIR
        call wrbuf
        pop hl
        push hl
        ld a,C_WRITE
        call sector
        pop hl
        pop bc
        ret c
        inc hl
        djnz .l
        ret

; entries that fit: min(128, (sectors - 32) / 514)
capacity:
        in a,(P_SIZE)
        ld l,a
        in a,(P_SIZE+1)
        ld h,a
        in a,(P_SIZE+2)
        ld e,a                  ; E:HL = sectors
        ld bc,32
        or a
        sbc hl,bc
        ld a,e
        sbc a,0
        ld e,a
        jr c,.none
        ld d,0                  ; count
        ld bc,514
.l:     or a
        sbc hl,bc
        ld a,e
        sbc a,0
        ld e,a
        jr c,.done
        inc d
        ld a,d
        cp 128
        jr c,.l
.done:  ld a,d
        ld (cap),a
        ret
.none:  xor a
        ld (cap),a
        ret

; directory sectors 1-16 to DIR
loaddir:
        ld hl,1
        ld de,DIR
        ld b,16
.l:     push bc
        push de
        push hl
        ld a,C_READ
        call sector
        pop hl
        pop de
        pop bc
        ret c
        push bc
        push hl
        ex de,hl
        call rdbufhl            ; (uses B)
        ex de,hl
        pop hl
        pop bc
        inc hl
        djnz .l
        or a
        ret

; write the directory sector of the selected entry
savedir:
        ld a,(cur)
        rrca
        rrca
        rrca
        and 15                  ; sector - 1
        push af
        add a,a                 ; * 512 = high byte * 2
        ld h,a
        ld l,0
        ld de,DIR
        add hl,de
        call wrbuf
        pop af
        inc a
        ld l,a
        ld h,0
        ld a,C_WRITE
        jp sector

; HL = directory entry of the selected one
entry:  ld a,(cur)
entryA: ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; * 64
        ld de,DIR
        add hl,de
        ret

; LBA of the selected entry's state: 32 + cur * 514
datalba:
        ld a,(cur)
        ld l,a
        ld h,0
        add hl,hl               ; * 2
        ld d,h
        ld e,l
        ld h,l                  ; * 512 = (cur * 2) << 8
        ld l,0
        add hl,de               ; * 514
        ld de,32
        add hl,de
        ld a,l
        out (P_LBA),a
        ld a,h
        out (P_LBA+1),a
        xor a
        out (P_LBA+2),a
        ret

; ----------------------------------------------------------------------------
; Screen
; ----------------------------------------------------------------------------
vdpinit:
        ld hl,vdpregs
        ld b,12
.r:     ld a,(hl)
        out (99h),a
        inc hl
        ld a,(hl)
        out (99h),a
        inc hl
        djnz .r
        xor a                   ; palette from colour 0
        out (99h),a
        ld a,90h
        out (99h),a
        ld hl,palette
        ld bc,209Ah             ; 32 bytes
        otir
        ld hl,(4004h)           ; CGTABL: the BIOS font, BIOS at 4000h here
        ld de,4000h
        add hl,de
        ld de,0800h
        call vaddr
        ld bc,0800h
.f:     ld a,(hl)
        out (98h),a
        inc hl
        dec bc
        ld a,b
        or c
        jr nz,.f
        ret

vdpregs:
        db 00h,80h, 50h,81h, 00h,82h, 01h,84h, 0F4h,87h, 08h,88h
        db 02h,89h, 00h,8Ah, 00h,8Bh, 00h,8Eh, 00h,8Fh, 00h,90h

palette:                        ; the MSX2 colours: RB, G
        db 00h,0, 00h,0, 11h,6, 33h,7, 17h,1, 27h,3, 51h,1, 27h,6
        db 71h,1, 73h,3, 61h,6, 64h,6, 11h,4, 65h,2, 55h,5, 77h,7

; DE = VRAM address
vaddr:  ld a,e
        out (99h),a
        ld a,d
        and 3Fh
        or 40h
        out (99h),a
        ret

; B = row, C = column: VRAM address in DE
rowcol: ld a,b
        ld e,a
        ld d,0
        ex de,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; * 8
        push hl
        add hl,hl
        add hl,hl               ; * 32
        pop de
        add hl,de               ; * 40
        ld e,c
        ld d,0
        add hl,de
        ex de,hl
        ret

; text at HL (0 ends it) at row B, column C
print:  push hl
        call rowcol
        call vaddr
        pop hl
.l:     ld a,(hl)
        or a
        ret z
        out (98h),a
        inc hl
        jr .l

cls:    ld de,0
        call vaddr
        ld bc,960
.l:     ld a," "
        out (98h),a
        dec bc
        ld a,b
        or c
        jr nz,.l
        ret

; message line (row 21)
msg:    push hl
        ld bc,1500h
        call rowcol
        call vaddr
        ld b,40
.c:     ld a," "
        out (98h),a
        djnz .c
        pop hl
        ld bc,1501h
        jp print

drawlist:
        ld a,(cap)
        or a
        ret z
        ld a,(top)
        ld c,a                  ; entry
        ld b,LTOP               ; row
.row:   ld a,(cap)
        cp c
        jr z,.blank
        jr c,.blank
        push bc
        call drawentry
        pop bc
        jr .next
.blank: push bc
        ld c,0
        call rowcol
        call vaddr
        ld b,40
.sp:    ld a," "
        out (98h),a
        djnz .sp
        pop bc
.next:  inc c
        inc b
        ld a,b
        cp LTOP+ROWS
        jr c,.row
        ret

; entry C at row B
drawentry:
        push bc
        ld c,0
        call rowcol
        call vaddr
        pop bc
        ld a,(cur)
        cp c
        ld a,">"
        jr z,.cur
        ld a," "
.cur:   out (98h),a
        ld a,c
        inc a                   ; number 1-128, three digits
        ld d,0
.h:     cp 100
        jr c,.h0
        sub 100
        inc d
        jr .h
.h0:    ld e,0
.t:     cp 10
        jr c,.t0
        sub 10
        inc e
        jr .t
.t0:    ld l,a
        ld a,d
        or a
        ld a," "
        jr z,.p1
        ld a,d
        add a,"0"
.p1:    out (98h),a
        ld a,d
        or e
        ld a," "
        jr z,.p2
        ld a,e
        add a,"0"
.p2:    out (98h),a
        ld a,l
        add a,"0"
        out (98h),a
        ld a," "
        out (98h),a
        ld a,c
        call entryA
        ld a,(hl)
        or a
        jr z,.empty
        push hl
        ld de,16
        add hl,de
        ld b,NAMELEN
.n:     ld a,(hl)
        out (98h),a
        inc hl
        djnz .n
        ld a," "
        out (98h),a
        pop hl
        inc hl
        inc hl
        ld b,14
.d:     ld a,(hl)
        out (98h),a
        inc hl
        djnz .d
        ret
.empty: ld hl,m_empty
        ld b,35
.e:     ld a,(hl)
        out (98h),a
        inc hl
        djnz .e
        ret

; ----------------------------------------------------------------------------
; Keyboard
; ----------------------------------------------------------------------------
; one frame: wait for the VDP's frame flag (S#0 bit 7, no interrupts)
frame:  in a,(99h)
.w:     in a,(99h)
        rlca
        jr nc,.w
        ret

scan:   ld hl,keys
        ld de,prev
        ld c,0
.r:     ld a,(hl)
        ld (de),a               ; previous state
        in a,(0AAh)
        and 0F0h
        or c
        out (0AAh),a
        in a,(0A9h)
        cpl
        ld (hl),a
        inc hl
        inc de
        inc c
        ld a,c
        cp 9
        jr nz,.r
        ld a,(keys+6)
        and 1
        ld (shift),a
        ret

; A = character or key code of a newly pressed key (held keys repeat)
getkey: call frame
        call scan
        ld hl,keys
        ld de,prev
        ld c,0                  ; row * 8
.r:     ld a,c
        cp 48                   ; row 6: shift, ctrl, ...: no keys
        jr z,.next
        ld a,(de)
        cpl
        and (hl)                ; newly pressed
        jr z,.next
        ld b,a
.bit:   srl b
        jr c,.got
        inc c
        jr .bit
.next:  inc hl
        inc de
        ld a,c
        add a,8
        ld c,a
        cp 72
        jr c,.r
        ld a,(lastk)            ; nothing new: repeat a held key
        or a
        jr z,getkey
        dec a
        ld c,a
        rrca
        rrca
        rrca
        and 15
        ld e,a
        ld d,0
        ld hl,keys
        add hl,de
        ld a,c
        and 7
        ld b,a
        ld a,(hl)
        inc b
.sh:    dec b
        jr z,.tst
        rrca
        jr .sh
.tst:   rrca
        jr nc,.rel
        ld hl,rept
        dec (hl)
        jr nz,getkey
        ld (hl),3
        jr .map
.rel:   xor a
        ld (lastk),a
        jr getkey
.got:   ld a,c
        inc a
        ld (lastk),a
        ld a,20
        ld (rept),a
.map:   ld a,(lastk)
        dec a
        ld e,a
        ld d,0
        ld hl,kmap
        ld a,(shift)
        or a
        jr z,.u
        ld hl,kmaps
.u:     add hl,de
        ld a,(hl)
        or a
        jr z,getkey
        ret

; Y / N: zero flag for Y
yesno:  call getkey
        and 0DFh
        cp "Y"
        ret z
        cp "N"
        jr z,.no
        cp K_ESC
        jr nz,yesno
.no:    or 1
        ret

; edit namebuf: zero flag when accepted
getname:
        ld hl,m_name
        call msg
        ld c,NAMELEN            ; cursor at the end of the name
.end:   dec c
        jp m,.empty
        ld hl,namebuf
        ld e,c
        ld d,0
        add hl,de
        ld a,(hl)
        cp " "
        jr z,.end
.empty: inc c
.show:  push bc
        ld hl,namebuf+NAMELEN
        ld a,(hl)
        push af
        ld (hl),0
        ld hl,namebuf
        ld bc,1507h
        call print
        pop af
        ld (namebuf+NAMELEN),a
        pop bc
        push bc                 ; cursor: the character inverted is not
        ld a,c                  ; available, so show it as "_"
        add a,7
        ld c,a
        ld b,15h
        call rowcol
        call vaddr
        pop bc
        ld a,c
        cp NAMELEN
        jr nc,.key
        ld a,"_"
        out (98h),a
.key:   push bc
        call getkey
        pop bc
        cp K_RET
        ret z
        cp K_ESC
        jr z,.esc
        cp K_BS
        jr z,.bs
        cp " "
        jr c,.show
        cp 127
        jr nc,.show
        ld b,a
        ld a,c
        cp NAMELEN
        jr nc,.show
        ld hl,namebuf
        ld e,c
        ld d,0
        add hl,de
        ld (hl),b
        inc c
        jr .show
.bs:    ld a,c
        or a
        jr z,.show
        dec c
        ld hl,namebuf
        ld e,c
        ld d,0
        add hl,de
        ld (hl)," "
        jr .show
.esc:   or 1
        ret

; "DD-MM-YY HH:MM" from the RTC
getdate:
        ld a,13
        out (0B4h),a
        ld a,8                  ; block 0, timer on
        out (0B5h),a
        ld hl,datebuf
        ld de,8*256+7           ; day 10, day 1
        call .pair
        ld (hl),"-"
        inc hl
        ld de,10*256+9
        call .pair
        ld (hl),"-"
        inc hl
        call .year
        ld (hl)," "
        inc hl
        ld de,5*256+4
        call .pair
        ld (hl),":"
        inc hl
        ld de,3*256+2
.pair:  ld a,d
        call .dig
        ld a,e
.dig:   out (0B4h),a
        in a,(0B5h)
        and 0Fh
        add a,"0"
        ld (hl),a
        inc hl
        ret
.year:  ld a,12                  ; the RTC counts from 1980
        call .rd
        ld b,a
        add a,a
        add a,a
        add a,b
        add a,a                 ; tens * 10
        ld b,a
        ld a,11
        call .rd
        add a,b
        add a,80
        cp 100
        jr c,.y
        sub 100
.y:     ld b,47                 ; "0" - 1
.yt:    inc b
        sub 10
        jr nc,.yt
        add a,58                ; 10 + "0"
        ld (hl),b
        inc hl
        ld (hl),a
        inc hl
        ret
.rd:    out (0B4h),a
        in a,(0B5h)
        and 0Fh
        ret

; ----------------------------------------------------------------------------
; Data
; ----------------------------------------------------------------------------
magic:  db "NMS8245 SAVE LIBRARY",1
stmagic: db "8245SS",1,0        ; MAGIC in rtl/savestate.sv
title:  db "NMS 8245 SAVE MANAGER",0
line:   db "----------------------------------------",0
help:   db " RET load  S save  D delete  ESC back",0
m_none: db "Choose a place for the game.",0
m_nolib:
        db "No library: mount one, then a key.",0
m_format:
        db "New library: prepare it? (Y/N)",0
m_loading:
        db "Loading...",0
m_bad:  db "This save is damaged.",0
m_saving:
        db "Saving...",0
m_saved:
        db "Saved.",0
m_over: db "Replace this save? (Y/N)",0
m_del:  db "Delete this save? (Y/N)",0
m_deleted:
        db "Deleted.",0
m_error:
        db "Library error. ESC: back to the game",0
m_name: db "Name:",0
m_empty:
        db "-                                  "

; key matrix: rows 0-8, bit 0 first
kmap:   db "01234567"
        db "89-=",92,"[];"
        db 39,"`,./",0,"ab"
        db "cdefghij"
        db "klmnopqr"
        db "stuvwxyz"
        db 0,0,0,0,0,0,0,0
        db 0,0,K_ESC,0,0,K_BS,0,K_RET
        db " ",0,0,0,K_LEFT,K_UP,K_DOWN,K_RIGHT
kmaps:  db ")!@#$%^&"
        db "*(_+|{}:"
        db 34,"~<>?",0,"AB"
        db "CDEFGHIJ"
        db "KLMNOPQR"
        db "STUVWXYZ"
        db 0,0,0,0,0,0,0,0
        db 0,0,K_ESC,0,0,K_BS,0,K_RET
        db " ",0,0,0,K_LEFT,K_UP,K_DOWN,K_RIGHT
