

# 🚀 RISC-V Design – Day 1

![RISC-V](https://img.shields.io/badge/Architecture-RISC--V-blue?style=for-the-badge)
![Day](https://img.shields.io/badge/Workshop-Day%201-orange?style=for-the-badge)
![ISA](https://img.shields.io/badge/ISA-RV32I%20%7C%20RV64I-green?style=for-the-badge)

## 📚 Table of Contents

1. [Introduction to RISC-V ISA](#1-introduction-to-risc-v-isa)
2. [GNU Compiler Toolchain](#2-gnu-compiler-toolchain)
3. [From Applications to Hardware](#3-from-applications-to-hardware)
4. [Introduction to Basic RISC-V Peripherals](#4-introduction-to-basic-risc-v-peripherals)
5. [Lab Work – RISC-V Software Toolchain](#5-lab-work--risc-v-software-toolchain)
6. [Integer Number Representation](#6-integer-number-representation)
7. [Learning Outcomes](#7-learning-outcomes)

---

## 1. Introduction to RISC-V ISA

### 🔹 RISC-V

RISC-V is an open-standard Instruction Set Architecture (ISA) based on Reduced Instruction Set Computer (RISC) principles.

An Instruction Set Architecture defines the instructions that a processor can understand and execute. It acts as an interface between software and hardware.

### ✨ Features of RISC-V

- Open and freely available ISA standard.
- Simple and modular instruction set.
- Supports 32-bit and 64-bit architectures.
- Extensible with optional instruction extensions.
- Suitable for embedded systems and processor design.

### 🖥️ RISC-V Architecture Overview

```mermaid
flowchart TD
    A["💻 Software"] --> B["RISC-V ISA"]
    B --> C["🧠 Processor"]
    C --> D["ALU"]
    C --> E["Registers"]
    C --> F["Control Unit"]
    C --> G["Memory"]
    C --> H["Peripherals"]
    style A fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    style B fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
    style C fill:#fef3c7,stroke:#d97706,color:#78350f
    style D fill:#dcfce7,stroke:#16a34a,color:#14532d
    style E fill:#fce7f3,stroke:#db2777,color:#831843
    style F fill:#cffafe,stroke:#0891b2,color:#164e63
    style G fill:#ffedd5,stroke:#ea580c,color:#7c2d12
    style H fill:#e0e7ff,stroke:#4f46e5,color:#312e81
```

### 🔹 RISC-V Base Integer Architectures

| Architecture | Description |
|---|---|
| RV32I | 32-bit base integer instruction set |
| RV64I | 64-bit base integer instruction set |

---

## 2. GNU Compiler Toolchain

### 🔹 Compiler Toolchain

The GNU Compiler Toolchain is a collection of software tools used to convert source code into executable machine code.

### 🛠️ Important Tools

| Tool | Purpose |
|---|---|
| GCC | Compiles C programs |
| Assembler | Converts assembly into machine code |
| Linker | Combines object files and libraries |
| Objdump | Displays disassembled instructions |
| GDB | Helps debug programs |

### 🔄 Compilation Workflow

```mermaid
flowchart TD
    A["📝 C Source Code"] --> B["⚙️ GCC Compiler"]
    B --> C["Assembly Code"]
    C --> D["🔧 Assembler"]
    D --> E["Object File"]
    E --> F["🔗 Linker"]
    F --> G["🚀 Executable"]
    G --> H["RISC-V Processor / Simulator"]
    style A fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    style B fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
    style C fill:#fef3c7,stroke:#d97706,color:#78350f
    style D fill:#dcfce7,stroke:#16a34a,color:#14532d
    style E fill:#fce7f3,stroke:#db2777,color:#831843
    style F fill:#cffafe,stroke:#0891b2,color:#164e63
    style G fill:#ffedd5,stroke:#ea580c,color:#7c2d12
    style H fill:#e0e7ff,stroke:#4f46e5,color:#312e81
```

### 💡 Example

A C program:

```c
#include <stdio.h>

int main()
{
    int a = 10, b = 20;
    int sum = a + b;

    printf("Sum = %d", sum);
    return 0;
}
```

The compiler converts this program into instructions that the target processor can execute.

---

## 3. From Applications to Hardware

### 🔹 Introduction

Applications are written using high-level programming languages such as C. These programs are converted into machine instructions before being executed by the processor.

### 🔄 Software to Hardware Flow

```mermaid
flowchart TD
    A["💻 Application"] --> B["C Program"]
    B --> C["Compiler"]
    C --> D["Assembly / Machine Code"]
    D --> E["Processor"]
    E --> F["Hardware Operations"]
    F --> G["📤 Output"]
    style A fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    style B fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
    style C fill:#fef3c7,stroke:#d97706,color:#78350f
    style D fill:#dcfce7,stroke:#16a34a,color:#14532d
    style E fill:#fce7f3,stroke:#db2777,color:#831843
    style F fill:#cffafe,stroke:#0891b2,color:#164e63
    style G fill:#ffedd5,stroke:#ea580c,color:#7c2d12
```

### 🔹 Main Processor Components

- **ALU:** Performs arithmetic and logical operations.
- **Registers:** Store data and intermediate results.
- **Control Unit:** Controls instruction execution.
- **Memory:** Stores program instructions and data.
- **Input/Output Interfaces:** Connect the processor with external devices.

### ⚙️ Instruction Execution Cycle

1. Fetch – Processor fetches an instruction from memory.
2. Decode – Processor understands the instruction.
3. Execute – Processor performs the required operation.

---

## 4. Introduction to Basic RISC-V Peripherals

### 🔹 What are Peripherals

Peripherals are hardware devices or interfaces that allow a processor to communicate with external devices and the surrounding environment.

### 🔌 Types of Peripherals

| Peripheral | Description | Example |
|---|---|---|
| GPIO | General Purpose Input/Output | LED, Switch |
| UART | Serial communication | Serial terminal |
| SPI | Synchronous serial communication | Display, Sensor |
| I2C | Two-wire communication | Sensors, EEPROM |
| Timer | Generates timing events | Delay generation |
| Interrupt Controller | Manages interrupts | Hardware event handling |

### 🖥️ Peripheral Architecture

```mermaid
flowchart TD
    A["🧠 RISC-V Processor"]
    A --> B["GPIO"]
    A --> C["UART"]
    A --> D["SPI"]
    A --> E["I2C"]
    A --> F["Timer"]
    A --> G["Interrupt Controller"]
    B --> H["💡 LED / Switch"]
    C --> I["Serial Terminal"]
    D --> J["Display / Sensor"]
    E --> K["I2C Sensors"]
    style A fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
    style B fill:#dcfce7,stroke:#16a34a,color:#14532d
    style C fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    style D fill:#fef3c7,stroke:#d97706,color:#78350f
    style E fill:#fce7f3,stroke:#db2777,color:#831843
    style F fill:#cffafe,stroke:#0891b2,color:#164e63
    style G fill:#ffedd5,stroke:#ea580c,color:#7c2d12
```

### 🌍 Real-World Applications

- GPIO – Controlling LEDs and reading switches.
- UART – Communicating with serial devices.
- SPI – Connecting displays and sensors.
- I2C – Connecting multiple sensors.
- Timer – Generating periodic events.
- Interrupts – Responding to hardware events.

---

## 5. Lab Work – RISC-V Software Toolchain

### 🎯 Objective

To understand how C programs are compiled and executed using the RISC-V software toolchain.

### 🧪 Practical Exercise: Sum of Numbers from 1 to N

**C Program:**

```c
#include <stdio.h>

int main()
{
    int i, sum = 0;

    for(i = 1; i <= 100; i++)
    {
        sum = sum + i;
    }

    printf("Sum of numbers from 1 to 100 is %d", sum);

    return 0;
}
```

**Expected Output:**

```text
Sum of numbers from 1 to 100 is 5050
```

### 🔧 Tools Used

- RISC-V GCC Compiler
- GNU Binutils
- Spike RISC-V Simulator
- Proxy Kernel (PK)

### 🔹 Practical Workflow

1. Write the C source program.
2. Compile using GCC.
3. Generate the executable file.
4. Disassemble the executable.
5. Execute the program using Spike.
6. Observe and verify the output.

---

## 6. Integer Number Representation

### 🔹 Introduction

Computers represent numbers using binary digits (0 and 1). Integer numbers can be represented as signed or unsigned values.

### 6.1 Unsigned Number Representation

Unsigned numbers represent only non-negative values.

For an n-bit unsigned number, the range is:

`0 to 2^n - 1`

For a 64-bit unsigned number:

`0 to 2^64 - 1`

### 6.2 Signed Number Representation

Signed numbers represent both positive and negative values.

Modern computer systems commonly use Two's Complement representation for signed integers.

For an n-bit signed number, the range is:

`-2^(n-1) to 2^(n-1) - 1`

For a 64-bit signed number:

`-2^63 to 2^63 - 1`

### 6.3 Signed vs Unsigned

| Feature | Signed | Unsigned |
|---|---|---|
| Negative values | Supported | Not supported |
| Positive values | Supported | Supported |
| Representation | Two's Complement | Binary |
| 64-bit range | -2^63 to 2^63 - 1 | 0 to 2^64 - 1 |

### 💡 Example

For an 8-bit number:

- Unsigned range: 0 to 255
- Signed range: -128 to 127

---

## 7. Learning Outcomes

After completing Day 1, the following concepts are covered:

- Understanding RISC-V ISA fundamentals.
- Introduction to the GNU Compiler Toolchain.
- Understanding software-to-hardware conversion.
- Identifying basic processor components and peripherals.
- Compiling and executing RISC-V programs.
- Understanding signed and unsigned integer representations.

---

<p align="center">
  <b>🚀 RISC-V Design | Day 1 Completed</b>
  <br>
  <i>Learn • Code • Compile • Execute</i>
</p>




## 2. Lab Work for RISC-V Software Toolchain

### 2.1 Introduction to RISC-V Practical Environment

The RISC-V Software Toolchain provides a set of tools to compile, assemble, link, inspect, and execute programs designed for RISC-V processors.

In this lab, we use C programs to understand how high-level code is converted into RISC-V machine instructions.

**Objectives of this lab:**

- Write and execute C programs.
- Understand RISC-V cross-compilation.
- Generate assembly and machine code.
- Inspect executable files using disassembly.
- Simulate program execution using Spike.
- Understand basic debugging techniques.

### 2.2 Program to Compute the Sum from 1 to N

**Aim:** Write a C program to calculate the sum of natural numbers from 1 to N.

**Mathematical formula:**

\[
Sum = \frac{N(N+1)}{2}
\]

For example, if N = 5:

\[
Sum = 1+2+3+4+5 = 15
\]

**C Program:**

```c
#include <stdio.h>

int main()
{
    int n = 100;
    int sum = 0;

    for (int i = 1; i <= n; i++)
    {
        sum = sum + i;
    }

    printf("Sum of numbers from 1 to %d is %d\n", n, sum);

    return 0;
}
```

**Output:**

```text
Sum of numbers from 1 to 100 is 5050
```

**Program Explanation:**

1. `n = 100` specifies the upper limit.
2. `sum = 0` initializes the sum.
3. The `for` loop starts from 1.
4. Each number is added to the previous sum.
5. The loop continues until `i` becomes greater than 100.
6. The final result is displayed using `printf()`.

### Program Execution Flow

```mermaid
flowchart TD
    A["Start"] --> B["Initialize n = 100"]
    B --> C["Initialize sum = 0, i = 1"]
    C --> D{"Is i <= n?"}
    D -->|Yes| E["sum = sum + i"]
    E --> F["i = i + 1"]
    F --> D
    D -->|No| G["Print sum = 5050"]
    G --> H["Stop"]
```

### 2.3 GCC Compilation

GCC stands for GNU Compiler Collection. It is used to compile C and other supported programming languages.

A normal GCC compiler generates executable code for the system on which it runs.

**Compile using GCC:**

```bash
gcc sum1ton.c -o sum1ton
```

**Execute the program:**

```bash
./sum1ton
```

**Expected output:**

```text
Sum of numbers from 1 to 100 is 5050
```

### 2.4 RISC-V Cross Compilation

Cross-compilation means compiling a program on one computer for execution on a different target architecture.

For example, we can use an x86 Linux computer to compile a program for a RISC-V processor.

The RISC-V GCC compiler is called a cross-compiler because it generates code for the RISC-V target architecture.

**Compilation command:**

```bash
riscv64-unknown-elf-gcc sum1ton.c -o sum1ton
```

**Important compiler options:**

| Option | Description |
|---|---|
| `-o` | Specifies the output file name |
| `-O0` | No optimization |
| `-O2` | Optimization for performance |
| `-Ofast` | Enables aggressive optimizations |
| `-march=rv64imac` | Specifies the target instruction set |
| `-mabi=lp64` | Specifies the application binary interface |

Example:

```bash
riscv64-unknown-elf-gcc -O2 -march=rv64imac -mabi=lp64 sum1ton.c -o sum1ton
```

**Note:** Compiler options should match the target processor and the installed toolchain configuration.

### Cross-Compilation Flow

```mermaid
flowchart TD
    A["C Program on Host Computer"] --> B["RISC-V Cross Compiler"]
    B --> C["RISC-V Object Code"]
    C --> D["Linker"]
    D --> E["RISC-V Executable"]
    E --> F["RISC-V Simulator or Hardware"]
```

### 2.5 RISC-V Code Compilation and Disassembly

Disassembly is the process of converting machine-code instructions into a human-readable assembly representation.

It helps us understand how the compiler translates C statements into processor instructions.

**Command:**

```bash
riscv64-unknown-elf-objdump -d sum1ton
```

Here:
- `objdump` displays information about object files and executables.
- `-d` disassembles executable sections.
- `sum1ton` is the generated executable file.

**Example RISC-V Assembly Instruction:**

```assembly
add a0, a1, a2
```

Meaning:

- `a1` contains the first operand.
- `a2` contains the second operand.
- `add` performs addition.
- The result is stored in `a0`.

**Why is disassembly important?**

- Helps understand compiler output.
- Shows the actual processor instructions.
- Helps study registers and instruction formats.
- Useful for debugging and performance analysis.

### 2.6 Understanding Spike Simulator

Spike is an instruction set simulator for RISC-V.

It allows developers to execute RISC-V programs in a simulated environment without requiring a physical RISC-V processor.

**Main uses of Spike:**

- Simulating RISC-V instruction execution.
- Testing compiled RISC-V programs.
- Understanding processor behavior.
- Debugging programs.
- Learning RISC-V architecture.

**Execution command:**

```bash
spike pk sum1ton
```

Here:
- `spike` starts the RISC-V simulator.
- `pk` is the Proxy Kernel.
- `sum1ton` is the RISC-V executable.

**Expected output:**

```text
Sum of numbers from 1 to 100 is 5050
```

The exact command depends on the executable format and installed simulator environment.

### 2.7 Spike Simulation Flow

```mermaid
flowchart TD
    A["C Source Program"] --> B["RISC-V GCC"]
    B --> C["RISC-V Executable"]
    C --> D["Spike Simulator"]
    D --> E["Proxy Kernel"]
    E --> F["Instruction Execution"]
    F --> G["Program Output"]
```

### 2.8 Debugging Using Spike

Debugging is the process of identifying and correcting errors in a program.

Spike provides a debugging mode that allows us to inspect processor execution.

**Start Spike in interactive debugging mode:**

```bash
spike -d pk sum1ton
```

Some useful Spike debugger commands:

| Command | Purpose |
|---|---|
| `help` | Displays available debugger commands |
| `reg 0 a0` | Displays register `a0` in hart 0 |
| `pc 0` | Displays the program counter |
| `q` | Quits the debugger |

**Important concepts:**

- **Program Counter (PC):** Holds the address of the instruction being executed.
- **Register:** Small, fast storage locations inside the processor.
- **Instruction:** An operation that the processor executes.
- **Debugging:** Helps inspect program execution and identify errors.

### 2.9 Complete RISC-V Practical Workflow

```mermaid
flowchart TD
    A["Write C Program"] --> B["Compile using RISC-V GCC"]
    B --> C["Generate Executable"]
    C --> D["Inspect using Objdump"]
    D --> E["Run using Spike"]
    E --> F["Check Program Output"]
    F --> G["Debug if Required"]
    G --> H["Verify Final Result"]
```

### 2.10 Practical Commands Summary

| Operation | Command |
|---|---|
| Compile using GCC | `gcc sum1ton.c -o sum1ton` |
| Run GCC output | `./sum1ton` |
| Compile for RISC-V | `riscv64-unknown-elf-gcc sum1ton.c -o sum1ton` |
| Disassemble | `riscv64-unknown-elf-objdump -d sum1ton` |
| Run using Spike | `spike pk sum1ton` |
| Debug using Spike | `spike -d pk sum1ton` |

### 2.11 Learning Outcomes

After completing this lab, we can:

- Write and execute basic C programs.
- Understand the role of GCC and RISC-V cross-compilers.
- Convert C programs into RISC-V executable files.
- Inspect assembly instructions using Objdump.
- Simulate RISC-V programs using Spike.
- Understand basic debugging concepts.
- Identify the difference between host and target architectures.

### Key Takeaways

- GCC compiles C programs into executable files.
- Cross-compilation generates code for a different target architecture.
- Objdump helps inspect machine instructions.
- Spike simulates RISC-V processor execution.
- Debugging helps understand and correct program errors.



## 3. Integer Number Representation

### 3.1 Introduction to Number Representation

A computer stores and processes all data in binary form.

Binary number system uses only two digits:

- `0` – OFF / LOW
- `1` – ON / HIGH

Each binary digit is called a **bit**.

A group of 4 bits is called a **nibble**, and a group of 8 bits is called a **byte**.

| Unit | Number of Bits |
|---|---:|
| Bit | 1 |
| Nibble | 4 |
| Byte | 8 |
| Half Word | 16 |
| Word (RV32) | 32 |
| Double Word (RV64) | 64 |

In RISC-V, RV32 uses a 32-bit architecture, whereas RV64 uses a 64-bit architecture.

### 3.2 Understanding the Binary Number System

The binary number system is a base-2 number system.

Every position represents a power of 2.

**Example: Convert binary 1011 into decimal.**

| Binary Digit | Power of 2 | Value |
|---|---:|---:|
| 1 | 2³ | 8 |
| 0 | 2² | 0 |
| 1 | 2¹ | 2 |
| 1 | 2⁰ | 1 |

Therefore:

\[
1011_2 = 8+0+2+1 = 11_{10}
\]

**Binary to Decimal Diagram**

```text
Binary:       1       0       1       1
              |       |       |       |
Power:       2³      2²      2¹      2⁰
              |       |       |       |
Value:        8       0       2       1

              8 + 0 + 2 + 1 = 11
```

### 3.3 64-Bit Number System for Unsigned Numbers

An unsigned integer represents only non-negative values.

It does not use a bit to indicate a negative sign. All 64 bits are available to represent the number's magnitude.

**Range of a 64-bit unsigned integer:**

\[
0 \text{ to } 2^{64}-1
\]

\[
0 \text{ to } 18,446,744,073,709,551,615
\]

**Important points:**

- Uses all 64 bits for the number.
- Represents zero and positive numbers.
- Cannot represent negative numbers.
- Maximum value is \(2^{64}-1\).

**64-Bit Unsigned Representation**

```text
Bit position:

63                                                0
+------------------------------------------------+
| 0 | 0 | 0 | 0 | ................. | 0 | 0 | 1 |
+------------------------------------------------+
                 64 Bits
```

**Example:**

Decimal number 13 in binary:

\[
13 = 8+4+1
\]

\[
13_{10}=1101_2
\]

In 64-bit unsigned representation:

```text
00000000 00000000 00000000 00000000
00000000 00000000 00000000 00001101
```

### 3.4 64-Bit Number System for Signed Numbers

A signed integer represents both positive and negative numbers.

In modern computer systems, signed integers are generally represented using the **Two's Complement** method.

In a 64-bit signed integer:

- The most significant bit (MSB) indicates the sign.
- `0` represents a non-negative number.
- `1` represents a negative number.

**Range of a 64-bit signed integer:**

\[
-2^{63} \text{ to } 2^{63}-1
\]

\[
-9,223,372,036,854,775,808
\]

to

\[
9,223,372,036,854,775,807
\]

**64-Bit Signed Representation**

```text
63                                                0
+------------------------------------------------+
| S |                Remaining 63 Bits           |
+------------------------------------------------+

S = Sign bit
0 = Positive or zero
1 = Negative
```

### 3.5 Understanding Two's Complement

Two's complement is a method used to represent negative integers in binary.

To find the negative representation of a number:

1. Convert the positive number into binary.
2. Invert every bit (0 becomes 1 and 1 becomes 0).
3. Add 1 to the result.

**Example: Represent -5 using 8 bits.**

Step 1: Convert +5 into 8-bit binary.

```text
00000101
```

Step 2: Invert all bits.

```text
11111010
```

Step 3: Add 1.

```text
  11111010
+ 00000001
-----------
  11111011
```

Therefore:

\[
-5 = 11111011_2
\]

in 8-bit two's complement representation.

**Two's Complement Conversion Diagram**

```mermaid
flowchart TD
    A["Start with +5"] --> B["Binary: 00000101"]
    B --> C["Invert all bits"]
    C --> D["11111010"]
    D --> E["Add 1"]
    E --> F["11111011"]
    F --> G["Final Result: -5"]
```

### 3.6 Difference Between Signed and Unsigned Numbers

The same binary pattern can represent different decimal values depending on whether it is interpreted as signed or unsigned.

**Example using 8 bits:**

```text
Binary: 11111111
```

As an unsigned number:

\[
11111111_2 = 255
\]

As a signed two's complement number:

\[
11111111_2 = -1
\]

| Feature | Unsigned Integer | Signed Integer |
|---|---|---|
| Represents | Zero and positive values | Negative, zero and positive values |
| Sign bit | No separate sign bit | MSB indicates sign |
| 8-bit minimum | 0 | -128 |
| 8-bit maximum | 255 | 127 |
| 64-bit minimum | 0 | -2⁶³ |
| 64-bit maximum | 2⁶⁴ - 1 | 2⁶³ - 1 |

### 3.7 Visual Comparison of 8-Bit Ranges

```mermaid
flowchart TD
    A["8-Bit Number Representation"]
    A --> B["Unsigned"]
    A --> C["Signed - Two's Complement"]
    B --> D["0 to 255"]
    C --> E["-128 to +127"]
```

### 3.8 Signed and Unsigned Numbers in C

C provides different integer data types for signed and unsigned values.

**Example Program:**

```c
#include <stdio.h>

int main()
{
    signed int a = -10;
    unsigned int b = 10;

    printf("Signed value = %d\n", a);
    printf("Unsigned value = %u\n", b);

    return 0;
}
```

**Output:**

```text
Signed value = -10
Unsigned value = 10
```

**Important format specifiers:**

| Format Specifier | Purpose |
|---|---|
| `%d` | Signed decimal integer |
| `%u` | Unsigned decimal integer |
| `%x` | Hexadecimal integer |
| `%o` | Octal integer |

### 3.9 Understanding Integer Overflow

Integer overflow occurs when a calculation produces a value outside the range supported by the data type.

**Example:**

An 8-bit unsigned integer can store values from 0 to 255.

If we add 1 to 255, the result wraps around to 0 in 8-bit unsigned arithmetic.

```text
  11111111  (255)
+ 00000001  (1)
-----------
1 00000000

Stored 8-bit result: 00000000 (0)
```

**Note:** Signed integer overflow in C is undefined behavior. Do not assume that signed values always wrap around.

### 3.10 Why Integer Representation Is Important in RISC-V

Integer representation is important because the processor performs arithmetic and logical operations using binary data stored in registers.

RISC-V provides instructions for arithmetic, comparison, and data movement.

Examples:

| Instruction | Description |
|---|---|
| `ADD` | Adds two register values |
| `SUB` | Subtracts one register value from another |
| `ADDI` | Adds an immediate value |
| `SLT` | Signed less-than comparison |
| `SLTU` | Unsigned less-than comparison |

**Signed and Unsigned Comparison Example:**

```assembly
slt  x5, x6, x7
sltu x8, x6, x7
```

- `SLT` performs a signed comparison.
- `SLTU` performs an unsigned comparison.

The same bit pattern can produce different comparison results depending on the instruction used.

### 3.11 Key Takeaways

- Computers represent data using binary digits (0 and 1).
- One byte contains 8 bits.
- RV64 uses 64-bit integer registers.
- Unsigned 64-bit integers represent values from 0 to 2⁶⁴ - 1.
- Signed 64-bit integers generally use two's complement representation.
- Signed 64-bit range is -2⁶³ to 2⁶³ - 1.
- Two's complement is used to represent negative numbers.
- Signed and unsigned values can interpret the same binary pattern differently.
- RISC-V provides separate signed and unsigned comparison instructions.


<img width="1672" height="941" alt="image" src="https://github.com/user-attachments/assets/d059c336-497d-47f5-afa3-529136b868cb" />



<img width="768" height="1024" alt="image" src="https://github.com/user-attachments/assets/fd2f7ce1-9d16-4aba-b4da-885368c6bf3a" />
