*> call_c2.cob
IDENTIFICATION DIVISION.
PROGRAM-ID. CALLC.

DATA DIVISION.
WORKING-STORAGE SECTION.
*> Null-terminated string for C compatibility (appends hex 00)
01 C-STRING PIC X(15) VALUE "COBOL data pass" & X"00".

*> GnuCOBOL specific types mapping to standard C types
01 C-UINT8  BINARY-CHAR UNSIGNED VALUE 250.
01 C-UINT32 BINARY-LONG UNSIGNED VALUE 3000000000.
01 C-INT64  BINARY-DOUBLE        VALUE -9000000000000.
01 C-FLOAT  FLOAT-SHORT          VALUE 3.14159.
01 C-DOUBLE FLOAT-LONG           VALUE 2.718281828459.

PROCEDURE DIVISION.
    DISPLAY 'Calling C function...'.
    
    *> Strings passed BY REFERENCE (as char*), scalars BY VALUE
    CALL 'my_c_function' USING 
        BY REFERENCE C-STRING
        BY VALUE C-UINT8
        BY VALUE C-UINT32
        BY VALUE C-INT64
        BY VALUE C-FLOAT
        BY VALUE C-DOUBLE.
        
    DISPLAY 'Returned to COBOL.'.
    STOP RUN.
