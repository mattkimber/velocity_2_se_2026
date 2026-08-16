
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

CAR_X equ (SCREEN_WIDTH / 2) - (SPRITE_SIZE / 2)
CAR_Y equ (SCREEN_HEIGHT / 2) - (SPRITE_SIZE / 2)

CAR_OFFSET equ (CAR_Y * SCREEN_WIDTH) + CAR_X
QBASIC_HEADER_SIZE equ 4

public DrawCar
DrawCar PROC FAR USES ds si es di bbSegm:WORD, bbOffs:WORD, csSegm:WORD, csOffs:WORD, x:WORD, y:WORD

    mov es, bbSegm            ; back buffer segment
    mov di, bbOffs            ; back buffer address

    mov ds, csSegm            ; sprite segment
    mov si, csOffs            ; sprite offset

    mov ax, SCREEN_WIDTH      ; calculate sprite location
    mul y
    add ax, x
    add di, ax

    add si, QBASIC_HEADER_SIZE

    mov dx, SPRITE_SIZE

blit_loop_y:
    mov cx, SPRITE_SIZE

blit_loop_x:
    mov al, byte ptr ds:[si]
    test al, al
    jz skip_pixel           ; don't draw 0-value pixels

    mov byte ptr es:[di], al
skip_pixel:

    inc si
    inc di

    dec cx
    jnz blit_loop_x

    add di, SCREEN_WIDTH - SPRITE_SIZE

    dec dx
    jnz blit_loop_y

    ret
DrawCar ENDP

END DrawCar