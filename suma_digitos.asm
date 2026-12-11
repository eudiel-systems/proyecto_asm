.MODEL SMALL
.STACK 100h
.DATA
msg1 DB 'Ingrese primer digito (0-4): $'
msg2 DB 0Dh, 0Ah, 'Ingrese segundo digito (0-5): $'
msgRes DB 0Dh, 0Ah, 'Resultado de la suma: $'
num1 DB ?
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
MOV num1, AL
MOV AH, 09h
LEA DX, msg2
INT 21h
MOV AH, 01h
INT 21h
SUB AL, '0'
ADD AL, num1
ADD AL, '0'
MOV BL, AL
MOV AH, 09h
LEA DX, msgRes
INT 21h
MOV DL, BL
MOV AH, 02h
INT 21h
MOV AH, 4Ch
INT 21h
END INICIO