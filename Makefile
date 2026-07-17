# Makefile
CC = gcc
COBC = cobc
# Enforce free format to suppress the margin note
# -free: so we don't get a warning for not starting our code at column 8
#        ('strict column formatting')
COBFLAGS = -free

all: hello call_c call_c2 call_c3 call_c4 hello2

# Build minimal standalone COBOL program
# -x flag tells cobc to build an executable
hello: hello.cob
	$(COBC) -x hello.cob

# Compile C source into an object file
c_func.o: c_func.c
	$(CC) -c c_func.c -o c_func.o
# Compile C source into an object file
c_func2.o: c_func2.c
	$(CC) -c c_func2.c -o c_func2.o

# Build COBOL executable and link the C object file
call_c: call_c.cob c_func.o
	$(COBC) -x call_c.cob c_func.o -free
# Build COBOL executable and link the C object file
# Value size warning: "COBOL data pass" is 15 characters, but appending & X"00" adds a 16th byte.
#                     Fix: Change 01 C-STRING PIC X(15) to 01 C-STRING PIC X(16).
call_c2: call_c2.cob c_func2.o
	$(COBC) -x call_c2.cob c_func2.o -free

# ---------------------------------------------
# call_c3: Compile .cob to .o and link manually
# ---------------------------------------------

# 1. Compile the C function
c_func3.o: c_func3.c
	$(CC) -c c_func3.c -o c_func3.o

# 2. Compile the custom C main wrapper
main3.o: main3.c
	$(CC) -c main3.c -o main3.o

# 3. Compile the COBOL code to a standard object file (-c only)
call_c3.o: call_c3.cob
	$(COBC) $(COBFLAGS) -c call_c3.cob

# 4. Link them all together. 
# -x tells cobc to produce an executable. It will use main() from main3.o.
call_c3: call_c3.o c_func3.o main3.o
	$(COBC) -x main3.o call_c3.o c_func3.o -o call_c3
# ---------------------------------------------
# call_c4: Using copybooks (headers)
# ---------------------------------------------
c_func4.o: c_func4.c c_func4.h
	$(CC) -c c_func4.c -o c_func4.o

# The executable depends on the .cpy files too
call_c4: call_c4.cob c_func4.o c_func4_def.cpy c_func4_call.cpy
	$(COBC) $(COBFLAGS) -x call_c4.cob c_func4.o -o call_c4

clean:
	rm -f hello call_c call_c2 c_func.o c_func2.o call_c3 call_c4 c_func3.o c_func4.o main3.o hello2 hello2.c hello2.c.h hello2.c.l.h

# Add to your Makefile

# ---------------------------------------------
# hello2: Translate .cob to .c, then compile with gcc
# ---------------------------------------------

# 1. Translate COBOL to C.
# -C stops the process after generating C code.
# -x ensures the generated C code includes the main() entry point.
hello2.c: hello2.cob
	$(COBC) $(COBFLAGS) -C -x hello2.cob

# 2. Compile the generated C code directly using standard C compiler.
# You must manually link the GnuCOBOL runtime library (-lcob).
hello2: hello2.c
	$(CC) hello2.c -lcob -o hello2

