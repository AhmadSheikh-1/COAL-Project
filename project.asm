org 100h

jmp start

; ---------------- DATA ----------------

correctPin db '1234'
inputPin   db '0000'

msg1 db 13,10,'==== PIN LOCK SYSTEM ====',13,10,'$'
msg2 db 13,10,'Enter 4-digit PIN (0-4 only): $'
msg3 db 13,10,'ACCESS GRANTED!$'
msg4 db 13,10,'WRONG PIN!$'
msg5 db 13,10,'SYSTEM LOCKED AFTER 3 ATTEMPTS!$'
msg6 db 13,10,'Attempts Left: $'
invalidMsg db 13,10,'ONLY NUMBERS FROM 0 TO 4 ALLOWED!$'

attempts db 3

; ---------------- CODE ----------------

start:

mainLoop:

    ; Show title
    mov dx, msg1
    mov ah, 09h
    int 21h

    ; Ask for PIN
    mov dx, msg2
    mov ah, 09h
    int 21h

    ; Read PIN
    mov si, inputPin
    mov cx, 4

readLoop:

    mov ah, 01h
    int 21h

    ; Check if less than 0
    cmp al, '0'
    jb invalidInput

    ; Check if greater than 4
    cmp al, '4'
    ja invalidInput

    mov [si], al
    inc si

    loop readLoop

    ; Compare PIN
    mov si, inputPin
    mov di, correctPin
    mov cx, 4

compareLoop:

    mov al, [si]
    cmp al, [di]

    jne wrongPin

    inc si
    inc di

    loop compareLoop

    ; Correct PIN
    mov dx, msg3
    mov ah, 09h
    int 21h

    jmp exit

invalidInput:

    mov dx, invalidMsg
    mov ah, 09h
    int 21h

    jmp mainLoop

wrongPin:

    mov dx, msg4
    mov ah, 09h
    int 21h

    dec byte [attempts]

    cmp byte [attempts], 0
    je locked

    ; Show attempts left
    mov dx, msg6
    mov ah, 09h
    int 21h

    mov al, [attempts]
    add al, '0'

    mov dl, al
    mov ah, 02h
    int 21h

    jmp mainLoop

locked:

    mov dx, msg5
    mov ah, 09h
    int 21h

exit:

    mov ah, 4Ch
    int 21h