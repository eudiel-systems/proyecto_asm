.MODEL SMALL
.STACK 100h
.DATA
msg1 DB 'Ingrese un digito (0-9): $'
msgPar DB 0Dh, 0Ah, 'El numero es PAR.$'
msgImp DB 0Dh, 0Ah, 'El numero es IMPAR.$'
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
MOV AH, 0
MOV BL, 2
DIV BL
CMP AH, 0
JZ es_par
MOV AH, 09h
LEA DX, msgImp
INT 21h
JMP fin
es_par:
MOV AH, 09h
LEA DX, msgPar
INT 21h
fin:
MOV AH, 4Ch
INT 21h
END INICIO