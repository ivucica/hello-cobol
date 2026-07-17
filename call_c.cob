*> call_c.cob
*> COBOL program demonstrating a call to a C function
IDENTIFICATION DIVISION.
PROGRAM-ID. CALLC.
PROCEDURE DIVISION.
    DISPLAY 'Calling C function...'.
    
    *> Call the external C function by its exact name
    CALL 'my_c_function'.
    
    DISPLAY 'Returned to COBOL.'.
    STOP RUN.
