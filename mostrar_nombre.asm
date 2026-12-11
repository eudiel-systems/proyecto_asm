.MODEL SMALL
.STACK 100h
.DATA
nombre DB 'Nombre: Juan Carlos Perez Mamani', 0Dh, 0Ah, '$'
carrera DB 'Carrera: Ingenieria de Sistemas - Proyecto Final ASM$'
.CODE
INICIO:
MOV AX, @DATA
MOV DS, AX
MOV AH, 09h
LEA DX, nombre
INT 21h
LEA DX, carrera
INT 21h
MOV AH, 4Ch
INT 21h
END INICIO