*> c_func4_call.cpy
*> "Header" wrapper for the function call to ensure strict type usage
CALL 'multiply_numbers' USING 
    BY VALUE C-FUNC4-A 
    BY VALUE C-FUNC4-B 
    RETURNING C-FUNC4-RES.
