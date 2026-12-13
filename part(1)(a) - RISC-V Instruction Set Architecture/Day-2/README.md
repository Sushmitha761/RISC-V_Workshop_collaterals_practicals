# Day-2  APPLICATION BINARY INTERFACE

## 🔗 Introduction to ABI (Application Binary Interface)

ABI defines the rules for communication between software programs and the processor.


<img width="1262" height="665" alt="Screenshot 2026-12-10 174958" src="https://github.com/user-attachments/assets/bf510bd8-41d9-4793-9a7e-7332481ad82d" />


### 📌 Main Functions
- Defines register usage.
- Specifies function calling conventions.
- Handles function arguments and return values.
- Defines stack and memory usage.

### ⚙️ Basic Verification Flow

Verification is the process of checking whether a hardware design works correctly according to its specifications.

### 🔄 Verification Steps

```text
📝 RTL Design
     ⬇️
🧪 Testbench Creation
     ⬇️
⚙️ Compilation
     ⬇️
▶️ Simulation
     ⬇️
📊 Output Verification
```

### 🛠️ Tools Used

| Tool | Purpose |
|---|---|
| Verilog | Hardware description language |
| Icarus Verilog | Compiles Verilog code |
| VVP | Runs simulation |
| GTKWave | Displays simulation waveforms |

### 🎯 Learning Outcome

Understood the basics of ABI, function calling conventions and the hardware verification process.



## 🔗 Introduction to Application Binary Interface (ABI)

ABI stands for **Application Binary Interface**. It defines the rules that allow compiled programs and functions to communicate with each other and the processor.

### 📌 Key Components of ABI

- **Registers:** Defines how processor registers are used.
- **Function Calling:** Specifies how functions are called.
- **Arguments:** Defines how function inputs are passed.
- **Return Values:** Specifies how function results are returned.
- **Stack:** Defines how memory is managed during function calls.

### ⚙️ RISC-V ABI Registers

| Register | Purpose |
|---|---|
| `ra` | Return Address |
| `sp` | Stack Pointer |
| `a0–a7` | Function Arguments |
| `t0–t6` | Temporary Registers |
| `s0–s11` | Saved Registers |

<img width="1462" height="721" alt="Screenshot 2026-12-10 180309" src="https://github.com/user-attachments/assets/2147d221-9cde-4fcb-9b2f-f95a0ffe6cb2" />

<img width="1413" height="728" alt="Screenshot 2026-12-10 180412" src="https://github.com/user-attachments/assets/05247a36-347d-411e-abfa-688208f0f276" />


## 💾 Memory Allocation for Double Words

<img width="1217" height="701" alt="Screenshot 2026-12-10 180739" src="https://github.com/user-attachments/assets/55fe52b8-ba03-4f0c-b646-9476f58a59a7" />

In RISC-V, a **Double Word** contains 64 bits (8 bytes). Memory allocation assigns space in memory to store data.

<img width="1031" height="671" alt="Screenshot 2026-12-10 181428" src="https://github.com/user-attachments/assets/0a839511-f954-4bd0-99b2-65300e12d701" />

### 📌 Important Points

- 1 Bit = 0 or 1
- 1 Byte = 8 Bits
- 1 Word = 32 Bits
- 1 Double Word = 64 Bits (8 Bytes)
- RV64 uses 64-bit registers.
- Double-word data is accessed using load and store instructions.

### 🔄 Memory Representation

```text
       Double Word = 64 Bits
┌──────────────────────────────┐
│  Byte 7 │ Byte 6 │ ... │ Byte 0 │
└──────────────────────────────┘
             8 Bytes
```

### ⚙️ RISC-V Instructions

```asm
ld x5, 0(x10)   # Load 64-bit data
sd x5, 8(x10)   # Store 64-bit data
```

- `ld` – Load Doubleword
- `sd` – Store Doubleword

- <img width="1257" height="736" alt="Screenshot 2026-12-10 181604" src="https://github.com/user-attachments/assets/2550301a-3c44-47cf-88e3-37234d4b5e22" />


### 🎯 Learning Outcome

Understood how 64-bit double-word data is stored, loaded and accessed in RISC-V memory.


## ⚙️ Load, Add and Store Instructions

RISC-V uses Load, Add and Store instructions to transfer data between memory and registers and perform arithmetic operations.


<img width="1233" height="740" alt="Screenshot 2026-12-10 181141" src="https://github.com/user-attachments/assets/3e9ed256-ce46-42f9-9c9e-f24c58aa33b0" />

### 📌 1. Load Instruction (LD)

Loads 64-bit data from memory into a register.

```asm
ld x5, 0(x10)
```
**Meaning:** Loads data from memory address `x10 + 0` into register `x5`.

### ➕ 2. Add Instruction (ADD)

Adds two register values and stores the result in another register.

```asm
add x7, x5, x6
```
**Meaning:** `x7 = x5 + x6`

### 💾 3. Store Instruction (SD)

Stores 64-bit data from a register into memory.

```asm
sd x7, 8(x10)
```
**Meaning:** Stores the value in `x7` at memory address `x10 + 8`.

### 🔄 Example: Load + Add + Store

```asm
ld  x5, 0(x10)    # Load first value
ld  x6, 8(x10)    # Load second value
add x7, x5, x6    # Add both values
sd  x7, 16(x10)   # Store the result
```

### 📊 Execution Flow

```text
Memory → Load → Registers
                    ↓
                 Addition
                    ↓
              Result Register
                    ↓
                  Store
                    ↓
                  Memory
```


## 🧩 RISC-V Instruction Formats – I, R and S Types

RISC-V instructions are divided into different formats based on their operations and operands.

### 1. I-Type (Immediate Type)

Used for immediate operations, load instructions and certain control-flow instructions.

**Format:**
```text
| imm[11:0] | rs1 | funct3 | rd | opcode |
```

**Example:**
```asm
addi x5, x6, 10
ld   x7, 0(x10)
```

- `rs1` – Source register
- `rd` – Destination register
- `imm` – Immediate value

### 2. R-Type (Register Type)

Used for arithmetic and logical operations between registers.

**Format:**
```text
| funct7 | rs2 | rs1 | funct3 | rd | opcode |
```

**Example:**
```asm
add x5, x6, x7
sub x8, x9, x10
```

- `rs1`, `rs2` – Source registers
- `rd` – Destination register
- `funct3`, `funct7` – Specify the operation

### 3. S-Type (Store Type)

Used to store register data into memory.

**Format:**
```text
| imm[11:5] | rs2 | rs1 | funct3 | imm[4:0] | opcode |
```

**Example:**
```asm
sd x5, 8(x10)
sw x6, 4(x11)
```

- `rs2` – Register containing data to store
- `rs1` – Base address register
- `imm` – Memory offset

### 📊 Comparison

| Type | Main Purpose | Example |
|---|---|---|
| I-Type | Immediate / Load | `addi` |
| R-Type | Register operations | `add` |
| S-Type | Store data | `sd` |

<img width="1296" height="717" alt="Screenshot 2026-12-10 181540" src="https://github.com/user-attachments/assets/1e172408-ef52-4e31-af60-52f857bcc158" />


<img width="1237" height="697" alt="Screenshot 2026-12-10 181326" src="https://github.com/user-attachments/assets/9f330997-36a4-40b1-b4cf-ab36c6c3aff1" />

<img width="1031" height="671" alt="Screenshot 2026-12-10 181428" src="https://github.com/user-attachments/assets/9c57055b-d18a-4236-9802-5001d7f34ef9" />



## 🧪 Lab Work – Using ABI Function Calls

### 🎯 Objective
To understand how C programs call RISC-V assembly functions using ABI conventions.

### 📌 Concept

ABI (Application Binary Interface) defines how functions communicate through registers, arguments, return values and stack memory.

### ⚙️ Important Registers

| Register | Purpose |
|---|---|
| `a0–a7` | Function arguments |
| `a0–a1` | Return values |
| `ra` | Return address |
| `sp` | Stack pointer |
| `s0–s11` | Saved registers |
| `t0–t6` | Temporary registers |

### 💻 Example: Assembly Function

**C Program (`main.c`)**

```c
#include <stdio.h>

extern int add(int a, int b);

int main() {
    int result = add(10, 20);
    printf("Sum = %d\n", result);
    return 0;
}
```

**Assembly Program (`add.s`)**

```asm
.text
.globl add

add:
    add a0, a0, a1
    ret
```

### 🔄 Execution Flow

```text
C Program
    ↓
Function Call
    ↓
Arguments in a0 and a1
    ↓
Assembly Function
    ↓
Addition
    ↓
Result in a0
    ↓
Return to C Program
```

### 🛠️ Compilation and Execution

```bash
riscv64-unknown-elf-gcc -o abi.elf main.c add.s
spike pk abi.elf
```

### 📤 Expected Output

```text
Sum = 30
```




## 🧪 Study a New Algorithm for Sum of 1 to N Using ASM

### 🎯 Objective
To calculate the sum of numbers from 1 to N using RISC-V Assembly Language and understand the Assembly function calling mechanism through ABI.

### 💡 Algorithm

Formula:

\[
Sum = \frac{N(N+1)}{2}
\]

**Steps:**
1. Pass the value of N to the Assembly function.
2. Calculate N + 1.
3. Multiply N by N + 1.
4. Divide the result by 2.
5. Return the sum.

### 💻 RISC-V Assembly Code

```asm
.text
.globl sum_n

sum_n:
    addi t0, a0, 1
    mul  t1, a0, t0
    srli a0, t1, 1
    ret
```
<img width="1531" height="817" alt="Screenshot 2026-12-10 182034" src="https://github.com/user-attachments/assets/b6794112-65ed-4553-bd85-911db376caaa" />

## 🔄 Review of Assembly Function Call

### 🎯 Objective
To understand how a C program calls an Assembly function and how data is passed and returned using the RISC-V ABI.

### 💡 Important ABI Registers

| Register | Purpose |
|---|---|
| `a0–a7` | Pass function arguments |
| `a0–a1` | Store return values |
| `ra` | Stores return address |
| `sp` | Stack pointer |
| `t0–t6` | Temporary registers |
| `s0–s11` | Saved registers |

### ⚙️ Function Call Example

**C Code:**
```c
extern int add(int a, int b);

int main() {
    int result = add(10, 20);
    return 0;
}
```


**C Code:**
```c
extern int add(int a, int b);

int main() {
    int result = add(10, 20);
    return 0;
}
```

<img width="1542" height="1033" alt="Screenshot 2026-12-10 182102" src="https://github.com/user-attachments/assets/bd6b57cc-b583-406b-906c-58c74fa57495" />


 ## LabWork Screenshots:


<img width="1917" height="1077" alt="Screenshot 2026-12-10 000526" src="https://github.com/user-attachments/assets/351b8703-a8a4-43da-96b6-ecf1016b9b2f" />

<img width="1860" height="507" alt="Screenshot 2026-12-10 001814" src="https://github.com/user-attachments/assets/685e51ae-5968-43e2-b48f-632532643af6" />

<img width="1105" height="342" alt="Screenshot 2026-12-10 000757" src="https://github.com/user-attachments/assets/87b00ae2-467e-4ea9-8b01-49034eb44d5f" />

 <img width="1863" height="708" alt="Screenshot 2026-12-10 001007" src="https://github.com/user-attachments/assets/85f25101-f19c-4102-bd19-913db6dc02ff" />

<img width="1845" height="597" alt="Screenshot 2026-12-10 001752" src="https://github.com/user-attachments/assets/d181917a-92c2-43c2-90e5-f24f593503a2" />

### Disaaembly section:
### <Main>

<img width="1917" height="1078" alt="Screenshot 2026-12-10 002300" src="https://github.com/user-attachments/assets/863acd1a-5950-4721-b2e5-0cd976db4ebd" />
<img width="1848" height="145" alt="Screenshot 2026-12-10 002321" src="https://github.com/user-attachments/assets/008acd50-cc9d-4257-94c7-760d3c11205e" />

## Basic Verifaction flow using Iverilog

### Lab to run C-program on Risc-v CPU

### PIcorva-32a

<img width="1917" height="1078" alt="Screenshot 2026-12-10 004904" src="https://github.com/user-attachments/assets/544362f3-52dc-4589-a757-2f687ed0a505" />

<img width="1917" height="1078" alt="Screenshot 2026-12-10 004921" src="https://github.com/user-attachments/assets/4a2e3f1e-4f88-4947-922e-706dc1252965" />
<img width="883" height="945" alt="Screenshot 2026-12-10 003130" src="https://github.com/user-attachments/assets/aa0a5050-1e68-4a98-ab7e-4cba7a66086f" />

<img width="885" height="652" alt="Screenshot 2026-12-10 003028" src="https://github.com/user-attachments/assets/71277cd1-8813-4086-8689-62e16918f881" />

<img width="880" height="771" alt="Screenshot 2026-12-10 003040" src="https://github.com/user-attachments/assets/154f97e4-92c3-426f-b577-8b43cf67cedb" />
<img width="876" height="626" alt="Screenshot 2026-12-10 003053" src="https://github.com/user-attachments/assets/aed86399-4bdf-44d0-a201-5653d0b9ec7f" />
<img width="956" height="1047" alt="Screenshot 2026-12-10 003145" src="https://github.com/user-attachments/assets/990a611f-a901-4cd2-883f-bfc837015752" />

<img width="983" height="1078" alt="Screenshot 2026-12-10 003323" src="https://github.com/user-attachments/assets/52e93107-dea6-4e6b-af3e-eb189bde08c0" />
<img width="950" height="1002" alt="Screenshot 2026-12-10 003331" src="https://github.com/user-attachments/assets/1bf8f59f-f1db-449b-adac-cd045f372c4a" />
<img width="881" height="852" alt="Screenshot 2026-12-10 003517" src="https://github.com/user-attachments/assets/d4b987ff-6a1d-448a-b8ee-3e0c45af1af8" />

<img width="1016" height="875" alt="Screenshot 2026-12-10 003643" src="https://github.com/user-attachments/assets/3ab5f0ee-384c-4fc3-b99f-2d748b5dabd6" />

### Folder

<img width="1915" height="635" alt="Screenshot 2026-12-10 005058" src="https://github.com/user-attachments/assets/ad033d5b-34d1-4608-9933-524bae19ed9d" />
<img width="961" height="1010" alt="Screenshot 2026-12-10 005439" src="https://github.com/user-attachments/assets/56095664-bef1-4cc4-b8ea-bdd3fe2b6856" />

## VIM
<img width="962" height="1051" alt="Screenshot 2026-12-10 003849" src="https://github.com/user-attachments/assets/df42c259-6de2-42b7-bc1a-472b9026a839" />

## Firmware
<img width="921" height="1067" alt="Screenshot 2026-12-10 004359" src="https://github.com/user-attachments/assets/2e94465d-e721-4d14-9492-3d4f4c84097f" />
<img width="953" height="1067" alt="Screenshot 2026-12-10 004203" src="https://github.com/user-attachments/assets/ef4400e3-e33c-455f-9338-f1feb7b5da74" />


### Files

<img width="961" height="1010" alt="Screenshot 2026-12-10 005439" src="https://github.com/user-attachments/assets/308fb4a0-bafa-4b1a-8057-0975fb7929c0" />

## 🎯 Learning Outcomes – Day 1 & Day 2

### 📘 Day 1 Outcomes
- Understood RISC-V architecture and basic ISA concepts.
- Learned important RISC-V keywords and terminology.
- Understood the C-to-RISC-V compilation process.
- Practiced GCC compilation and disassembly.
- Explored Spike simulator and debugging.
- Learned basic Assembly instructions and pseudo-instructions.
- Understood integer number representation and hardware implementation flow.

### 📗 Day 2 Outcomes
- Understood Application Binary Interface (ABI).
- Learned RISC-V register conventions and memory allocation.
- Practiced Load, Add and Store instructions.
- Understood C and Assembly function calls.
- Implemented the Sum of 1 to N algorithm using Assembly.
- Learned argument passing and return values through ABI registers.
- Explored the basic verification flow.

### 🚀 Overall Outcome
Successfully gained practical knowledge of RISC-V architecture, compilation, Assembly programming, ABI conventions, function calls and simulation using Spike.


<img width="1672" height="941" alt="image" src="https://github.com/user-attachments/assets/d059c336-497d-47f5-afa3-529136b868cb" />

### 💡 Skills Gained
`RISC-V` | `C Programming` | `Assembly Language` | `GCC` | `Spike` | `ABI` | `Debugging`
