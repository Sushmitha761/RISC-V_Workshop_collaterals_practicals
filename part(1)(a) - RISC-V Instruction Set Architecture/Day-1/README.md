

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

### 🔹 RISC-V?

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



