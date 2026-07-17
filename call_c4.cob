*> call_c4.cob
IDENTIFICATION DIVISION.
PROGRAM-ID. CALLC4.

DATA DIVISION.
WORKING-STORAGE SECTION.
*> Include variables
COPY 'c_func4_def.cpy'.

PROCEDURE DIVISION.
    MOVE 12 TO C-FUNC4-A.
    MOVE 10 TO C-FUNC4-B.
    
    *> Include the safe call wrapper
    COPY 'c_func4_call.cpy'.
    
    DISPLAY '12 * 10 is: ' C-FUNC4-RES.
    STOP RUN.
