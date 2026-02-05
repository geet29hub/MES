ORG 0000H

MOV A, #02H      ; A = 2
MOV B, #0AH      ; B = 10
MUL AB           ; A = 20

ADD A, #04H      ; A = 24 (BCD format → 24H)

END: SJMP END

END
