.MODEL SMALL
.STACK 100h
.DATA
msg_pedir DB 'Ingrese un digito (0-9): $'
msg_resultado DB 0Dh, 0Ah, 'El cuadrado es: $'
msg_error DB 0Dh, 0Ah, 'Error: Ingrese solo un digito valido (0-9).$'
.CODE
INICIO:
MOV AX, @DATA
MOV DS, AX
MOV AH, 09h
LEA DX, msg_pedir
INT 21h
MOV AH, 01h
INT 21h
MOV BL, AL
CMP BL, '0'
JL error_input
CMP BL, '9'
JG error_input
SUB BL, '0'
MOV AL, BL
MUL BL
MOV CL, AL
MOV AH, 09h
LEA DX, msg_resultado
INT 21h
CMP CL, 9
JLE un_digito
MOV AL, CL
MOV AH, 0
MOV BL, 10
DIV BL
MOV BX, AX
MOV DL, BL
ADD DL, '0'
MOV AH, 02h
INT 21h
MOV DL, BH
ADD DL, '0'
MOV AH, 02h
INT 21h
JMP salir
un_digito:
MOV DL, CL
ADD DL, '0'
MOV AH, 02h
INT 21h
JMP salir
error_input:
MOV AH, 09h
LEA DX, msg_error
INT 21h
salir:
MOV AH, 4Ch
INT 21h
END INICIO