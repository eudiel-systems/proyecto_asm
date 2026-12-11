.MODEL SMALL
.STACK 100h
.DATA
msg1 DB 'Ingrese una letra minuscula (a-z): $'
msg2 DB 0Dh, 0Ah, 'En MAYUSCULA es: $'
.CODE
INICIO:
MOV AX, @DATA
MOV DS, AX
MOV AH, 09h
LEA DX, msg1
INT 21h
MOV AH, 01h
INT 21h
SUB AL, 32
MOV BL, AL
MOV AH, 09h
LEA DX, msg2
INT 21h
MOV DL, BL
MOV AH, 02h
INT 21h
MOV AH, 4Ch
INT 21h
END INICIO