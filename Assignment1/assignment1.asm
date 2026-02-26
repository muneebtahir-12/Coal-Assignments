; ==============================
; BASIC REGISTER OPERATIONS IN 8086
; Assignment - Register Usage Demo
; ==============================

.MODEL SMALL
.STACK 100H

.DATA
    NUM1 DB 10       ; First number
    NUM2 DB 5        ; Second number
    RESULT DB ?      ; Store result

.CODE
MAIN PROC
    ; Initialize Data Segment
    MOV AX, @DATA
    MOV DS, AX
    
    ; ----- Using AX Register (Accumulator) -----
    MOV AL, NUM1     ; Load 10 into AL
    MOV AH, 0        ; Clear AH
    
    ; ----- Using BX Register (Base) -----
    MOV BL, NUM2     ; Load 5 into BL
    MOV BH, 0        ; Clear BH
    
    ; ----- Addition using registers -----
    ADD AL, BL       ; AL = 10 + 5 = 15
    MOV RESULT, AL   ; Store result
    
    ; ----- Using CX Register (Counter) -----
    MOV CX, 3        ; Loop counter = 3
    MOV AL, 0        ; Clear AL
    
LOOP_START:
    ADD AL, 2        ; Add 2 each time
    LOOP LOOP_START  ; AL = 6 after loop
    
    ; ----- Using DX Register (Data) -----
    MOV DL, AL       ; Copy AL to DL
    ADD DL, 30H      ; Convert to ASCII
    
    ; ----- Display result -----
    MOV AH, 02H      ; DOS print character
    INT 21H          ; Print character in DL
    
    ; ----- Exit Program -----
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN