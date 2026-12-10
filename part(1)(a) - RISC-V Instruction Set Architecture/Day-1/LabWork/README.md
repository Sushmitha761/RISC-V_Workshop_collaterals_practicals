
# 🚀 Introduction to RISC-V

RISC-V is an **open-source Instruction Set Architecture (ISA)** used to design processors. It follows the Reduced Instruction Set Computer (RISC) approach.

<img width="1887" height="536" alt="Screenshot 2026-12-10 165932" src="https://github.com/user-attachments/assets/840d5a55-4a67-464d-9b50-593df5ef7bea" />

<img width="1315" height="628" alt="Screenshot 2026-12-10 170059" src="https://github.com/user-attachments/assets/7804346a-4f01-4787-81f5-bad571193ecb" />


## 🔑 Basic RISC-V Keywords

| Keyword | Meaning |
|---|---|
| 🧩 ISA | Instruction Set Architecture |
| ⚙️ RISC | Reduced Instruction Set Computer |
| 💻 RV32 | 32-bit RISC-V architecture |
| 💻 RV64 | 64-bit RISC-V architecture |
| 📘 RV64I | Base Integer Instruction Set |
| ✖️ RV64M | Multiplication and Division Extension |
| 🔢 RV64F | Single-Precision Floating Point |
| 🔢 RV64D | Double-Precision Floating Point |
| 🔗 ABI | Application Binary Interface |
| 🛠️ RTL | Register Transfer Level |
| 🧠 CPU | Central Processing Unit |

## 📌 Important Tools

- **Compiler:** Converts C code into assembly or machine code.
- **Assembler:** Converts assembly into machine code.
- **Disassembler:** Converts machine code into readable assembly.
- **Spike:** RISC-V instruction set simulator.

## 💡 Example Instructions

```asm
li x5, 10       # Load value 10
mv x6, x5       # Copy value
add x7, x5, x6  # Add values
ret             # Return
```

## 🎯 Key Takeaway

RISC-V provides a simple, modular and open architecture for processor design and implementation.





## 🔄 From Applications to Hardware

A computer converts user applications into machine instructions that are executed by the processor.


<img width="1407" height="695" alt="Screenshot 2026-12-10 170241" src="https://github.com/user-attachments/assets/887fb132-cb0f-41c3-bcae-cc85d9b105d1" />

<img width="1402" height="740" alt="Screenshot 2026-12-10 170316" src="https://github.com/user-attachments/assets/5dd35aa8-27b2-46d0-9b0c-ae1d32e7e82f" />


### 🧩 Software to Hardware Flow

```text
👤 Application Software
        ⬇️
⚙️ System Software
        ⬇️
🔧 Compiler
        ⬇️
📝 Assembler
        ⬇️
💻 Machine Code
        ⬇️
🧠 Hardware (CPU)
```

<img width="1390" height="780" alt="Screenshot 2026-12-10 171108" src="https://github.com/user-attachments/assets/9da82178-dab2-4aba-bc6d-5f7da7e5dad2" />

### 📌 Main Components

| Component | Function |
|---|---|
| 🖥️ Application Software | Performs user tasks |
| ⚙️ System Software | Manages system resources |
| 🔧 Compiler | Converts C code into assembly |
| 📝 Assembler | Converts assembly into machine code |
| 🧠 Hardware | Executes machine instructions |

### 🎯 Learning Outcome

Understood how a high-level application program is converted into machine code and executed by the processor.

<img width="1435" height="752" alt="Screenshot 2026-12-10 171327" src="https://github.com/user-attachments/assets/c7214f17-e92a-4503-92ca-174000f895ea" />

## Instructions

### pseudo Instructions 

<img width="1145" height="667" alt="Screenshot 2026-12-10 171531" src="https://github.com/user-attachments/assets/27e966ea-2003-40ea-af0b-fabca436a6ed" />

### Base Integer Instructions RV64I 

<img width="1092" height="675" alt="Screenshot 2026-12-10 171558" src="https://github.com/user-attachments/assets/4cff2fd1-302e-40b6-be12-8c32bedbfb3b" />


### Multiply extension RV64M

<img width="1091" height="660" alt="Screenshot 2026-12-10 171622" src="https://github.com/user-attachments/assets/0e12f449-8747-4374-bc7b-34eebe6f7ceb" />

### Single and double precision floating point extension RV64F & RV64D

<img width="1153" height="671" alt="Screenshot 2026-12-10 171708" src="https://github.com/user-attachments/assets/9a388e7e-ecc9-4da7-a660-51d3c0a4dd27" />
 
###  Application Binary Interface

<img width="1120" height="635" alt="Screenshot 2026-12-10 171747" src="https://github.com/user-attachments/assets/f9e1f9c1-3a72-4614-b74b-71fc09b8510c" />

### Memory Allocation and Stack pointer

<img width="1105" height="622" alt="Screenshot 2026-12-10 171821" src="https://github.com/user-attachments/assets/c7632dad-dd4a-48af-8057-82b0aad18bba" />


## Labwork for RISC-V software Toolchain

### program to compute  sum from  1 to N
### RISCV GCC compile and Disassemble
### Spike Simulation And Debug

<img width="965" height="1078" alt="Screenshot 2026-12-08 180251" src="https://github.com/user-attachments/assets/f930a2e7-e9e9-42cb-852b-813bc1964a9a" />

<img width="1912" height="1076" alt="Screenshot 2026-12-09 193933" src="https://github.com/user-attachments/assets/7586ba59-30ac-41cb-84d2-005fc348e0d7" />

<img width="1917" height="1078" alt="Screenshot 2026-12-09 194102" src="https://github.com/user-attachments/assets/c53b3495-e412-4e82-a0f8-5f2e03254c04" />

<img width="1917" height="1078" alt="Screenshot 2026-12-09 194159" src="https://github.com/user-attachments/assets/43f3f1ca-cc9f-415d-b1cd-c1effe9241b9" />

<img width="1917" height="1078" alt="Screenshot 2026-12-09 210919" src="https://github.com/user-attachments/assets/44b0c075-8615-4fab-8616-c79b867d0306" />

<img width="1917" height="1078" alt="Screenshot 2026-12-09 211744" src="https://github.com/user-attachments/assets/cad87a77-b690-4d01-b7fb-d5234980173b" />


## Disassembly 

<img width="967" height="1078" alt="Screenshot 2026-12-09 222857" src="https://github.com/user-attachments/assets/17b7377f-3368-4bd6-8227-2b66117dba7a" />

<img width="898" height="231" alt="Screenshot 2026-12-09 222912" src="https://github.com/user-attachments/assets/462a3766-972c-422b-a8ba-ac1d67c5bf6e" />

<img width="893" height="663" alt="Screenshot 2026-12-09 223029" src="https://github.com/user-attachments/assets/625d78c0-f201-4322-8cdd-0ccd95b92c7a" />

<img width="1857" height="201" alt="Screenshot 2026-12-09 223724" src="https://github.com/user-attachments/assets/a152567e-b8cb-4417-9b9b-5919eed97fed" />


<img width="1917" height="1078" alt="Screenshot 2026-12-09 223813" src="https://github.com/user-attachments/assets/df5e37ef-31f0-46e8-b13f-e336073c36e1" />


## Spike

<img width="1917" height="1078" alt="Screenshot 2026-12-09 225318" src="https://github.com/user-attachments/assets/0b05a664-4330-4237-a87a-f19410a39f3e" />

<img width="1843" height="760" alt="Screenshot 2026-12-09 230424" src="https://github.com/user-attachments/assets/0587f52e-7447-4612-902e-117754627aea" />

<img width="1856" height="312" alt="Screenshot 2026-12-09 230444" src="https://github.com/user-attachments/assets/3b24dbb6-c0df-46ca-aa4e-0706f1c400ee" />


<img width="1917" height="1078" alt="Screenshot 2026-12-09 230605" src="https://github.com/user-attachments/assets/2e39e0b6-3d3d-429c-88de-ff96ce143373" />

<img width="852" height="532" alt="Screenshot 2026-12-09 230624" src="https://github.com/user-attachments/assets/a68a5b09-2f82-434d-a23e-3a81e723aae9" />


## RISC-V Lab Commands

### 1. GCC Compilation
Compile a C program using GCC.

```bash
gcc program.c -o program
./program
```

### 2. RISC-V GCC Compilation
Compile C code for the RISC-V architecture.

```bash
riscv64-unknown-elf-gcc -O2 -march=rv64imac -mabi=lp64 -o program.elf program.c
```

### 3. Disassembly
Convert the compiled RISC-V executable into readable assembly instructions.

```bash
riscv64-unknown-elf-objdump -d program.elf
```

### 4. Spike Simulation
Run the RISC-V program using the Spike simulator.

```bash
spike pk program.elf
```

### 5. Debugging
Run Spike in debug mode.

```bash
spike -d pk program.elf
```

Useful Spike debug commands:

| Command | Purpose |
|---|---|
| `r` | Display registers |
| `reg 0` | Display integer registers |
| `pc` | Display program counter |
| `q` | Quit debugger |



## 🔢 Integer Number Representation in RISC-V

RISC-V represents integer values in binary (0s and 1s).

<img width="1302" height="668" alt="Screenshot 2026-12-10 172149" src="https://github.com/user-attachments/assets/34ad1408-3837-427d-8c2a-70ef1478f09d" />

<img width="1303" height="597" alt="Screenshot 2026-12-10 173145" src="https://github.com/user-attachments/assets/5fa3982b-19a6-4d22-a863-c4aac55a268d" />


### 📌 Important Terms

| Term | Meaning |
|---|---|
| Bit | Smallest unit of data (0 or 1) |
| Byte | 8 bits |
| Half Word | 16 bits |
| Word | 32 bits |
| Double Word | 64 bits |
| MSB | Most Significant Bit |
| LSB | Least Significant Bit |

### 💻 64-bit Number Representation

A 64-bit value contains 64 bits, from bit 63 to bit 0.

```text
  MSB                                      LSB
   ↓                                        ↓
┌────┬────┬────┬────┬────┬────┬────┬────┐
│ 63 │ 62 │ .. │ .. │ .. │ .. │  1 │  0 │
└────┴────┴────┴────┴────┴────┴────┴────┘
              64 Bits
```
<img width="1198" height="657" alt="Screenshot 2026-12-10 172347" src="https://github.com/user-attachments/assets/21b494a2-2799-433c-bc0b-795b776234d9" />


### ➕ Signed Integer Representation

RISC-V uses **Two's Complement** to represent signed integers.

- Positive numbers: MSB is usually `0`.
- Negative numbers: represented using Two's Complement.


<img width="1198" height="657" alt="Screenshot 2026-12-10 172347" src="https://github.com/user-attachments/assets/943a53c1-ace3-4da7-930e-7b7284bb6ce4" />

<img width="1110" height="742" alt="Screenshot 2026-12-10 172435" src="https://github.com/user-attachments/assets/bc090c2e-cf79-4f8f-8ada-8e82374919d4" />

<img width="1202" height="497" alt="Screenshot 2026-12-10 172642" src="https://github.com/user-attachments/assets/652b17c6-aade-4162-ac9d-98184d0d2283" />

<img width="1317" height="581" alt="Screenshot 2026-12-10 172730" src="https://github.com/user-attachments/assets/ccba8f94-a2c3-4c02-991e-1f6d6e9325ba" />




### 🎯 Learning Outcome

Understood binary representation, bit positions, MSB, LSB and 64-bit integer storage in RISC-V


### labwork screenshots :

<img width="1917" height="1077" alt="Screenshot 2026-12-09 231840" src="https://github.com/user-attachments/assets/8efe746f-cc4f-4085-8942-8e426211b2bb" />
<img width="1916" height="1071" alt="Screenshot 2026-12-09 231912" src="https://github.com/user-attachments/assets/338c0f32-e539-49fc-addf-f062341ebd9b" />


<img width="773" height="103" alt="Screenshot 2026-12-09 232126" src="https://github.com/user-attachments/assets/898cf353-fdf0-4eff-a158-3738aac42da1" />

<img width="878" height="263" alt="Screenshot 2026-12-09 232133" src="https://github.com/user-attachments/assets/a376742b-b1b3-45aa-8a48-df34bb5b44ae" />

<img width="887" height="205" alt="Screenshot 2026-12-09 232158" src="https://github.com/user-attachments/assets/1e9ea62e-8523-473b-8f22-7d02c49986b4" />

<img width="1861" height="241" alt="Screenshot 2026-12-09 232507" src="https://github.com/user-attachments/assets/d939da8b-719c-4d05-a955-a50d3a4ccc6e" />

###  Vim  

<img width="1363" height="810" alt="Screenshot 2026-12-09 232538" src="https://github.com/user-attachments/assets/27381fa8-433d-4b6c-b102-e96ea59c44f8" />
### ouput
<img width="1853" height="203" alt="Screenshot 2026-12-09 232759" src="https://github.com/user-attachments/assets/e65b07d8-12aa-465f-ba3d-ccf7715c1179" />

<img width="900" height="250" alt="Screenshot 2026-12-09 232832" src="https://github.com/user-attachments/assets/1b29c9fe-abcc-4b73-a045-5d280f271ede" />

<img width="1836" height="203" alt="Screenshot 2026-12-09 233231" src="https://github.com/user-attachments/assets/b9305694-b901-44b5-989e-32fc5890d6e3" />

### Postive Signed

<img width="1917" height="375" alt="Screenshot 2026-12-09 234535" src="https://github.com/user-attachments/assets/b1f86137-b195-4f75-942e-810346e5b09a" /> 

<img width="1842" height="237" alt="Screenshot 2026-12-09 233257" src="https://github.com/user-attachments/assets/b8d8db67-edd9-4b01-95a4-6e4ee252f291" />


<img width="667" height="432" alt="Screenshot 2026-12-09 233345" src="https://github.com/user-attachments/assets/60b53801-d08f-4b55-bc43-e1f38000469e" />

### Lab to find highest and lowest number


<img width="1303" height="597" alt="Screenshot 2026-12-10 173145" src="https://github.com/user-attachments/assets/a28550f4-8690-47df-abb6-c8b36ed82e73" />


<img width="817" height="267" alt="Screenshot 2026-12-09 234619" src="https://github.com/user-attachments/assets/cba45945-ed5a-4def-b727-c07feb432767" />













