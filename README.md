# Assembly & C Programming - Class Activity

This repository contains solutions to the following programming tasks:

1. **Factorial in C** (`factorial.c`)
   - A C program that calculates the factorial of a user-input number.

2. **Sum from 15 to 25 in Assembly** (`sum_15_to_25.asm`)
   - An assembly program that adds numbers from 15 to 25 using a loop.

3. **Sum from 25 down to 15 in Assembly** (`sum_25_to_15.asm`)
   - An assembly program that adds numbers from 25 down to 15 using a decrementing loop.

4. **Factorial in Assembly called from C** (`factorial_asm.asm` and `call_factorial.c`)
   - An assembly implementation of factorial called from a C program.

## Compilation and Execution Instructions

### Prerequisites
- NASM (Netwide Assembler)
- GCC (GNU Compiler Collection)
- Linux environment (for assembly programs)

### 1. C Factorial Program
```bash
gcc -o factorial factorial.c
./factorial
```

### 2. 15 to 25 Sum (Assembly)
```bash
nasm -f elf64 -o sum_15_to_25.o sum_15_to_25.asm
ld -o sum_15_to_25 sum_15_to_25.o
./sum_15_to_25
```

### 3. 25 to 15 Sum (Assembly)
```bash
nasm -f elf64 -o sum_25_to_15.o sum_25_to_15.asm
ld -o sum_25_to_15 sum_25_to_15.o
./sum_25_to_15
```

### 4. Factorial with C and Assembly
```bash
# Assemble the factorial function
nasm -f elf64 -o factorial_asm.o factorial_asm.asm

# Compile the C program and link with the assembly object
gcc -o call_factorial call_factorial.c factorial_asm.o

# Run the program
./call_factorial
```

## Author
[Your Name]

## License
This project is licensed under the MIT License.
