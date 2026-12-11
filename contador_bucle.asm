.MODEL SMALL
.STACK 100h
.DATA
titulo DB 'Conteo automatico con LOOP: $'
.CODE
INICIO:
MOV AX, @DATA
MOV DS, AX
MOV AH, 09h
LEA DX, titulo
INT 21h
MOV CX, 9
MOV BL, '1'
ciclo:
MOV DL, BL
MOV AH, 02h
INT 21h
MOV DL, ' '
INT 21h
INC BL
LOOP ciclo
MOV AH, 4Ch
INT 21h
END INICIO