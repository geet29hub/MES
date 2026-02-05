ORG 0000H

; -------- Construct 33H (BCD for 33) --------
CLR A
ORL A, #10H      ; 1 in tens
ORL A, #20H      ; 2 in tens  → A = 30H
ORL A, #01H      ; 1 in units
ORL A, #02H      ; 2 in units → A = 33H
MOV R7, A        ; Store 33H

; -------- Construct 37H (BCD for 37) --------
CLR A
ORL A, #10H      ; 1 in tens
ORL A, #20H      ; 2 in tens  → A = 30H
ORL A, #01H
ORL A, #02H
ORL A, #04H      ; 1+2+4 = 7 → A = 37H

END: SJMP END

END
