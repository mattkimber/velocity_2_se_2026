
.model tiny, basic
.386
.code
ORG 100h

VGA_SEGMENT equ 0A000h
BORDER_SIZE equ 16
SCREEN_WIDTH equ 320
WINDOW_OFFSET equ (BORDER_SIZE * SCREEN_WIDTH) + BORDER_SIZE

DWORD_COUNT equ (SCREEN_WIDTH - (BORDER_SIZE * 2)) / 4

INITIAL_LINES equ (200 - (BORDER_SIZE * 2) - 38)

TRUNCATED_SCANLINE MACRO IGNORE_BYTES:REQ
    LOCAL REMAINDER

    REMAINDER = (4 - (IGNORE_BYTES MOD 4)) MOD 4

    mov cx, DWORD_COUNT - ((IGNORE_BYTES + 3) / 4)
    rep movsd

    IF REMAINDER AND 2
        movsw
    ENDIF
    IF REMAINDER AND 1
        movsb
    ENDIF

    add si, IGNORE_BYTES + (BORDER_SIZE * 2)
    add di, IGNORE_BYTES + (BORDER_SIZE * 2)
ENDM

public BlitScreen
BlitScreen PROC FAR USES ds si es di bbSegm:WORD, bbOffs:WORD

    mov dx, VGA_SEGMENT         ; VGA address
    mov es, dx
    mov di, WINDOW_OFFSET

    mov ds, bbSegm            ; back buffer segment
    mov si, bbOffs            ; back buffer address

    add si, WINDOW_OFFSET     ; align back buffer address to copy area

    mov dx, INITIAL_LINES       ; loop counter

screen_loop:

    mov cx, DWORD_COUNT        ; screen width is divisible by 4 and aligned
    rep movsd                  ; so use the 386+ instruction

    add si, BORDER_SIZE*2     ; align to next scanline
    add di, BORDER_SIZE*2

    dec dx
    jns screen_loop

    ; hand-rolled scanlines
    FOR val, < 5, 12, 15, 17, 19, 20, 23, 24, 26, 27, 28, 29, 30, 31, 32, 32, 34, 34, \
                35, 35, 36, 36, 37, 37, 37, 38, 38, 38, 39, 39, 39, 39, 39, 39, 39, \
                39, 39, 39 >
        TRUNCATED_SCANLINE val
    ENDM

    ret
BlitScreen ENDP

END BlitScreen