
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

<img width="1145" height="667" alt="Screenshot 2026-12-10 171531" src="https://github.com/user-attachments/assets/7cdaa1c7-3ded-48c6-8bcd-8e596b35271b" />

### Multiply extension RV64M

<img width="1091" height="660" alt="Screenshot 2026-12-10 171622" src="https://github.com/user-attachments/assets/0e12f449-8747-4374-bc7b-34eebe6f7ceb" />

### Single and double precision floating point extension RV64F & RV64D

<img width="1153" height="671" alt="Screenshot 2026-12-10 171708" src="https://github.com/user-attachments/assets/9a388e7e-ecc9-4da7-a660-51d3c0a4dd27" />













