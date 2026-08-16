.model tiny, basic
.386
.code
ORG 100h

TILE_SIZE equ 15
SCREEN_WIDTH equ 320

public DrawTrack
DrawTrack PROC FAR USES ds si es di bbSegm:WORD, bbOffs:WORD, tbASegm:WORD, tbAOffs:WORD, tbBSegm:WORD, tbBOffs:WORD, tmSegm:WORD, tmOffs:WORD, TileNumber:WORD, XOffs:WORD, YOffs:WORD

    LOCAL u:BYTE
    LOCAL v:BYTE
    LOCAL x:WORD

    cld                         ; clear direction flag

    mov u, 3                    ; setup loop counters

loop_u:
    mov v, 3                    ; setup inner loop counter

    mov ax, TILE_SIZE           ; calculate x + (u*TILE_SIZE)
    mul u
    add ax, XOffs

    cmp ax, 305                 ; don't draw if out of bounds
    jae skip_based_on_x         ; unsigned skip

    mov x, ax                   ; store this result on the stack
    
loop_v:
    mov ax, TILE_SIZE                  ; calculate y + (v*TILE_SIZE)
    mul v
    add ax, YOffs

    cmp ax, 185                 ; don't draw if out of bounds
    jae skip_based_on_y         ; unsigned skip

    mov bx, SCREEN_WIDTH
    mul bx                      ; work out the start address
    mov bx, x
    add ax, bx                  ; (y * SCREEN_WIDTH) + x
    mov di, ax

    ; work out the address in the tile translation map
    mov cx, TileNumber
    test cx, cx
    jz tile_is_zero

    mov es, tmSegm              ; set segment of tx map
    mov si, tmOffs              ; set offset of tx map

    dec cx                      ; tile offsets start at 1

    xor ax, ax
    mov al, u         
    mov bl, 59                  ; qbasic is column major
    mul bl
    mov dx, ax

    xor ax, ax
    mov al, v
    mov bl, 236
    mul bl

    add ax, dx
    add ax, cx

    mov bx, 2
    mul bx

    add si, ax                  ; add offset

    mov ax, es:[si]             ; get the tile translation index
    jmp tile_is_not_zero


tile_is_zero:
    mov ax, 23                  ; 23 is the default grass tile

tile_is_not_zero:

    mov es, bbSegm             ; set memory destination segment

    cmp ax, 250
    jge tile_block_b

tile_block_a:

    mov ds, tbASegm             ; set segment of tile block a
    mov si, tbAOffs             ; set offset of tile block a

    jmp prepare_blit

tile_block_b:

    sub ax, 250                 ; adjust index for tile block
    mov ds, tbBSegm             ; set segment of tile block b
    mov si, tbBOffs             ; set offset of tile block b

prepare_blit:

    mov bx, 232
    mul bl
    add si, ax
    add si, 4                   ; skip qbasic sprite header

    mov dx, TILE_SIZE           ; blit loop counter

loop_blit:

    ; unrolled copy of 15 bytes
    mov eax, dword ptr ds:[si]
    mov ebx, dword ptr ds:[si+4]
    mov ecx, dword ptr ds:[si+8]

    mov dword ptr es:[di], eax
    mov dword ptr es:[di+4], ebx
    mov dword ptr es:[di+8], ecx

    mov ax, word ptr ds:[si+12]
    mov bl, byte ptr ds:[si+14]

    mov word ptr es:[di+12], ax
    mov byte ptr es:[di+14], bl

    add si, TILE_SIZE           ; advance source
    add di, SCREEN_WIDTH        ; advance dest

    dec dx                      ; blit loop

    jnz loop_blit

skip_based_on_y:

    dec v                       ; v loop
    jns loop_v

skip_based_on_x:

    dec u                        ; u loop
    jns loop_u

    ret
DrawTrack ENDP

END DrawTrack