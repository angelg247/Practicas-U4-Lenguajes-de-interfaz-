;MATERIA: LENGUAJES DE INTERFAZ
;ALUMNO: GRANDE ESPINOZA JOSE ANGEL
;HORARIO: 8:00 - 9:00
;DOCENTE: DR.JOSE LUIS MEDINA JIMENEZ

INCLUDE Irvine32.inc

.data
aviso BYTE "Presiona una tecla para avanzar.",0
textoInicial BYTE "ABCD", 0
reemplazo BYTE "XY", 0
.code
main PROC
	;Manipulacion de color consola y texto
	mov eax, yellow + (blue * 16)
	call setTextColor
	call Clrscr

	mov edx, OFFSET aviso
	call WriteString
	call readChar

	;Mover cursor a la columna 64, fila 2
	mov dl, 64
	mov dh, 2
	call Gotoxy

	mov edx, OFFSET textoInicial
	call WriteString
	call readChar

	;Mover cursor a la columna 65, fila 2
	mov dl, 65
	mov dh, 2
	call Gotoxy

	;Cambia color de texto a negro y fondo blanco
	mov eax, black + (white * 16)
	call setTextColor
	call readChar

	mov edx, OFFSET reemplazo
	call WriteString
	call readCHar

	mov eax, yellow + (blue * 16)
	call setTextColor
	call Clrscr

	exit
main ENDP

END main