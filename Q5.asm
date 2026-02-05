ORG 0000H

MOV R0, #40H      ; Read pointer
MOV R1, #40H      ; Write pointer

SCAN:
MOV A, @R0        ; Read data
CJNE A, #0FFH, VALID
SJMP NEXT         ; Skip FFH

VALID:
MOV @R1, A        ; Store valid data
INC R1            ; Advance write pointer

NEXT:
INC R0            ; Advance read pointer
CJNE R0, #60H, SCAN

; Fill remaining memory with 00H
FILL:
MOV A, R1
CJNE A, #60H, ZERO_FILL
SJMP DONE

ZERO_FILL:
MOV @R1, #00H
INC R1
SJMP FILL

DONE:
SJMP DONE

END
