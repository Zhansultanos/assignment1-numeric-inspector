# assignment1-numeric-inspector

A) Project overview
its a x86-64 NASM program that showcases how CPU reads integers of various sizes and copies them through registers afterward it stores results in memory. 


B) Environemnt and program structure
I used SASM in windows 11 in x64 mode. I used three sections, .data and .bss and .text

.data contains seven initialized integers

.bss has six copies and six arithmetic results and all are reserved with resq 1 

.text has main 

global main makes main accesible to linker

main has various operations like copying values into its copies and showing how does each arithmetic operation work. 


C) Data representation
1) How do binary, decimal and hexadecial differ?
A: Binary uses zeros and ones, decimal uses 0-9 and hexadecimal uses A-F that are 10 to 15 and digits which represent 4 bits
2) How is decimal 42 written in binary and hexadecimal
A: 32 + 8 + 2, in binary its 0010 1010 and in hex its 0x2A
3) How large are the declared values?
A: byte_value is db(define byte) and is 1 byte or 8 bits.
word_value is dw(define word) and is 2 bytes and 16 bits
dword is dd(define double) and is 4 bytes or 32 bits
qword is dq(define quad) and is 8 bytes and 64 bits
first and second and signed numbers are all quadwords and has same size as qword
first_number occupies 8 bytes and value can change during execution
MULTIPLIER equ 3 here MULTIPLIER is constant and NASM doesnt allocate memory for it
5) How do signed and unsigned integers differ?
A: Unsigned is zero and positive numbers while signed can represent negative values
6) How does two's complement represent a negative integer
A: In order to show a negative number you invert ones and zeros and add one for example 01010 is 10101 and add one is 10110 which is -10
7) Why does x86-64  use little endian byte order
A: It makes accessing least significant byte much more convinient. For example, 0x1122334455667788 is stored in memory as 88 77 66 55 44 33 22 11 and you can access 88 insntalty because its occupies lowest address.
8) How does a register differ from a memory location?
A: A register is a small storage location inside the CPU. A memory location has an address. For example, mov rax, [first_number] copies 125 from memory into RAX. Later changes to RAX leave the original value in memory unchanged.
9)  What happens when MOVZX loads a value into a 64-bit register?
A: movzx rax, byte [byte_value] reads one byte and fills the remaining 56 bits with zeros. RAX becomes 0x000000000000002A no matter what it previosuly contained.
10) How do MOV and MOVZX differ?
A: mov copies a value while movzx reads a smaller byte or word and fills the rest with zeroes.
11) What do the instruction pointer and general-purpose registers do?
A: General purpose registers such as RAX or RCX temporarily store numbers and addresses and calculation results while intstruction pointer which tells CPU which instruction to execute and in which order. RIP stores address of the next instruction

D) Implementation and results
I saved each loaded value in its own eight-byte slot before reusing its register. The first four copies show how the same destination width can hold inputs of different sizes. The final two copies hold the operands used for arithmetic.
Data transfer
| Copy          | Expected hex        | Observed hex         |
| ---  | ---    | ---                 |
| `byte_copy`   | `0x2A`              | `0x000000000000002A` |
| `word_copy`   | `0x1234`            | `0x0000000000001234` |
| `dword_copy`  | `0x12345678`        | `0x0000000012345678` |
| `qword_copy`  | `0x1122334455667788`| `0x1122334455667788` |
| `first_copy`  | `0x7D`              | `0x000000000000007D` |
| `second_copy` | `0x08`              | `0x0000000000000008` |

Arithmetic
ADD, SUB and the two-operand form of IMUL overwrite the first operand. I saved each result before reloading RAX for the next calculation. For unsigned division, xor rdx, rdx clears the high half of the dividend in RDX:RAX. After div rcx, RAX holds the quotient and RDX holds the remainder. The same ADD instruction also works for −37 + 8 because the signed input uses two’s complement.
| Calculation | Instruction | Stored in | Expected | Actual |
| --- | --- | --- | ---: | ---: |
| 125 + 8 | `ADD` | `addition_result` | 133 | 133 |
| 125 − 8 | `SUB` | `subtraction_result` | 117 | 117 |
| 125 × 8 | `IMUL` | `multiplication_result` | 1000 | 1000 |
| 125 ÷ 8 | `DIV` | `quotient` | 15 | 15 |
| 125 mod 8 | `DIV` | `remainder` | 5 | 5 |
| −37 + 8 | `ADD` | `signed_result` | −29 | −29 |

SASM Verification
<img width="383" height="120" alt="image" src="https://github.com/user-attachments/assets/d877bc08-ab07-43d0-9b15-7aeaf45c132b" />
<img width="605" height="172" alt="image" src="https://github.com/user-attachments/assets/3540478d-d9ab-48f7-9586-5b5009473a9a" />
<img width="1291" height="213" alt="image" src="https://github.com/user-attachments/assets/8642213c-a3fe-4eb2-bda7-aba03fb5cf94" />





E) Instruction to assemble and run
1) Open settings in SASM and choose NASM and x64
2) Open numeric_inspector.asm and choose build and run.
3) Click the line number beside xor eax, eax and set a breakpoint then start debugging F5 if it pauses at start of main press F5 again
4) while paused write these in GDB command
   info registers rax rcx rdx
   x/6gd &addition_result
   x/6gx &byte_copy

F) Reflection 

It was a great frustration to complete this assignent. Even simple arithmetic operation required much more effort than it would in other languages. Main factors were complete unfamiliriality with assembler and unintuitive terminology like movzr or RAX and very different structures from other programming languages. Hopefully it being low level programming language will help me understand better how high level ones operate behind the scenes
