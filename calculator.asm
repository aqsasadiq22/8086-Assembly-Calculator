.model small
.stack 100h

.data
msg1 db 'Enter first number (0-9): $'
msg2 db 0Dh,0Ah,'Enter second number (0-9): $'
msg3 db 0Dh,0Ah,'Choose operation (+ - * /): $'
msg4 db 0Dh,0Ah,'Result = $'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; --- first number ---
    lea dx, msg1
    mov ah, 09h
    int 21h
    mov ah, 01h
    int 21h
    sub al, 30h
    mov bl, al

    ; --- second number ---
    lea dx, msg2
    mov ah, 09h
    int 21h
    mov ah, 01h
    int 21h
    sub al, 30h
    mov cl, al 

    ; --- operation ---
    lea dx, msg3
    mov ah, 09h
    int 21h
    mov ah, 01h
    int 21h

    cmp al, '+'
    je do_add
    cmp al, '-'
    je do_sub
    cmp al, '*'
    je do_mul
    cmp al, '/'
    je do_div
    jmp exit

do_add:
    mov al, bl
    add al, cl
    jmp show
do_sub:
    mov al, bl
    sub al, cl
    jmp show
do_mul:
    mov al, bl
    mul cl
    jmp show
do_div:
    mov al, bl
    mov ah, 0
    div cl
    jmp show

show:
    mov bl, al
    lea dx, msg4
    mov ah, 09h
    int 21h

    mov al, bl
    mov ah, 0
    mov bl, 10
    div bl
    mov bh, ah

    mov dl, al
    add dl, 30h
    mov ah, 02h
    int 21h

    mov dl, bh
    add dl, 30h
    mov ah, 02h
    int 21h

exit:
    mov ah, 4Ch
    int 21h
main endp
end main