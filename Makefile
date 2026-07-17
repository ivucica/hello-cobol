# Makefile
CC = gcc
COBC = cobc

all: hello call_c

# Build minimal standalone COBOL program
# -x flag tells cobc to build an executable
hello: hello.cob
	$(COBC) -x hello.cob

# Compile C source into an object file
c_func.o: c_func.c
	$(CC) -c c_func.c -o c_func.o

# Build COBOL executable and link the C object file
call_c: call_c.cob c_func.o
	$(COBC) -x call_c.cob c_func.o

clean:
	rm -f hello call_c c_func.o
