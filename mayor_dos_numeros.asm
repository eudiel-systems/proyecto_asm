.MODEL SMALL
.STACK 100h
.DATA
m1 DB 'Primer digito: $'
m2 DB 0Dh, 0Ah, 'Segundo digito: $'
mMay1 DB 0Dh, 0Ah, 'El PRIMER numero es mayor.$'
mMay2 DB 0Dh, 0Ah, 'El SEGUNDO numero es mayor.$'
mIgual DB 0Dh, 0Ah, 'Ambos numeros son IGUALES.$'
.CODE
INICIO:
MOV AX, @DATA
MOV DS, AX
MOV AH, 09h
LEA DX, m1
INT 21h
MOV AH, 01h
INT 21h
MOV BL, AL
MOV AH, 09h
LEA DX, m2
INT 21h
MOV AH, 01h
INT 21h
MOV BH, AL
CMP BL, BH
JE iguales
JG primero_mayor
MOV AH, 09h
LEA DX, mMay2
INT 21h
JMP fin
primero_mayor:
MOV AH, 09h
LEA DX, mMay1
INT 21h
JMP fin
iguales:
MOV AH, 09h
LEA DX, mIgual
INT 21h
fin:
MOV AH, 4Ch
INT 21h
END INICIO