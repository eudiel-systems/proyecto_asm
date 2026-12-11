.MODEL SMALL
.STACK 100h
.DATA
msg1 DB 'Ingrese primer digito (0-9): $'
msg2 DB 0Dh, 0Ah, 'Ingrese segundo digito (0-9): $'
msgRes DB 0Dh, 0Ah, 'Resultado multiplicacion: $'
factor1 DB ?
.CODE
INICIO:
MOV AX, @DATA
MOV DS, AX
MOV AH, 09h
LEA DX, msg1
INT 21h
MOV AH, 01h
INT 21h
SUB AL, '0'
MOV factor1, AL
MOV AH, 09h
LEA DX, msg2
INT 21h
MOV AH, 01h
INT 21h
SUB AL, '0'
MUL factor1
MOV BL, 10
DIV BL
MOV BX, AX
MOV AH, 09h
LEA DX, msgRes
INT 21h
MOV DL, BL
ADD DL, '0'
MOV AH, 02h
INT 21h
MOV DL, BH
ADD DL, '0'
MOV AH, 02h
INT 21h
MOV AH, 4Ch
INT 21h
END INICIO