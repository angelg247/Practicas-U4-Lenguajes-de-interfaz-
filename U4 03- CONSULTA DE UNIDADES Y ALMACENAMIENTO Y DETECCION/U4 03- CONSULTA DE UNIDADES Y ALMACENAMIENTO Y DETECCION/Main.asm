;MATERIA: LENGUAJES DE INTERFAZ
;ALUMNO: GRANDE ESPINOZA JOSE ANGEL
;HORARIO: 8:00 - 9:00
;DOCENTE: DR.JOSE LUIS MEDINA JIMENEZ

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL 

.data
    titulo BYTE "UNIDADES DISPONIBLES:", 0
    aviso BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
    salida BYTE "PRESIONE ESC PARA TERMINAR", 0
    msgError BYTE "Error al leer las unidades del sistema.", 0
    unidad BYTE "A:\", 0
    mascara DWORD ?

.code
main PROC
Actualizar:
    call Clrscr
    
    ; Mostrar titulo
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    call Crlf

    ; Obtener mascara de bits de unidades
    INVOKE GetLogicalDrives
    cmp eax, 0
    je ErrorLectura

    mov mascara, eax
    mov unidad, 'A'  
    
Revisar:
    test mascara, 1 ;Si el ultimo bit es 1 = unidad conectada 
    jz Siguiente             
    
    mov edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    shr mascara, 1 ;Recorre los bits a la derecha para evaluar el siguiente
    inc unidad
    cmp unidad, 'Z'
    jbe Revisar             

    ; Mostrar instrucciones al usuario
    call Crlf
    mov edx, OFFSET aviso
    call WriteString
    call Crlf
    mov edx, OFFSET salida
    call WriteString
    call Crlf

Esperar:
    call ReadChar           
    cmp al, 0               
    je Esperar              
    cmp al, 27              
    je Salir
    jmp Actualizar      

ErrorLectura:
    mov edx, OFFSET msgError
    call WriteString
    call Crlf

Salir:
    exit
main ENDP

END main