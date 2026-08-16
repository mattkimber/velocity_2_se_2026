
.model tiny, basic
.386
.code
ORG 100h

VGA_SEGMENT equ 0A000h
BORDER_SIZE equ 16

SCREEN_WIDTH equ 320
SCREEN_HEIGHT equ 200

WINDOW_OFFSET equ (BORDER_SIZE * SCREEN_WIDTH) + BORDER_SIZE

SPRITE_SIZE equ 20

DWORD_COUNT equ (SCREEN_WIDTH - (BORDER_SIZE * 2)) / 4
TOTAL_LINES equ (200 - (BORDER_SIZE * 2))

SHADOW_X equ (SCREEN_WIDTH / 2) - (SPRITE_SIZE / 2)
SHADOW_Y equ (SCREEN_HEIGHT / 2) - (SPRITE_SIZE / 2)

SHADOW_OFFSET equ (SHADOW_Y * SCREEN_WIDTH) + SHADOW_X
QBASIC_HEADER_SIZE equ 4

public DrawShadow
DrawShadow PROC FAR USES ds si es di bbSegm:WORD, bbOffs:WORD, csSegm:WORD, csOffs:WORD

    mov es, bbSegm            ; back buffer segment
    mov di, bbOffs            ; back buffer address

    mov ds, csSegm            ; sprite segment
    mov si, csOffs            ; sprite offset

    add di, SHADOW_OFFSET
    add si, QBASIC_HEADER_SIZE

    mov dx, SPRITE_SIZE

    
    xor bx, bx

blit_loop_y:
    mov cx, SPRITE_SIZE

blit_loop_x:
    mov al, byte ptr ds:[si]
    test al, al
    jz skip_pixel           ; don't draw 0-value pixels

    mov byte ptr es:[di], bl    ; shadow is always index 0
skip_pixel:

    inc si
    inc di

    dec cx
    jnz blit_loop_x

    add di, SCREEN_WIDTH - SPRITE_SIZE

    dec dx
    jnz blit_loop_y

    ret
DrawShadow ENDP

END DrawShadow