// main3.c
// Custom entry point to initialize the COBOL runtime
#include <libcob.h>

// GnuCOBOL translates the PROGRAM-ID (CALLC3) into a C function of the same name
extern int CALLC3();

int main(int argc, char **argv) {
    // 1. Initialize the runtime
    cob_init(argc, argv);
    
    // 2. Call the main COBOL module
    CALLC3();
    
    // 3. Clean up and exit
    cob_stop_run(0);
    return 0;
}
