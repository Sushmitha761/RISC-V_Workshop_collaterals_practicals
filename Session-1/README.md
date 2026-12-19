#  RISC-V Program Execution

## 🎯 Aim
To write and execute a C program that reads a three-digit number, divides it by 2, and displays the result using GCC and RISC-V GCC.

## 🛠️ Tools Used
- GitHub Codespaces
- C Programming
- GCC Compiler
- RISC-V GCC Compiler
- Spike Simulator
- Proxy Kernel (pk)

## 💻 Source Code

```c
#include <stdio.h>

int main()
{
    int num;
    float result;

    printf("Enter a three-digit number: ");
    scanf("%d", &num);

    result = num / 2.0;

    printf("Result = %.2f\n", result);

    return 0;
}
```

## ⚙️ Execution Steps

### 1. Native GCC Compilation

```bash
gcc divide.c -o divide
./divide
```

### 2. RISC-V GCC Compilation

```bash
riscv64-unknown-elf-gcc divide.c -o divide_riscv
```

### 3. Spike Simulation

```bash
spike pk divide_riscv
```

## 📤 Output

**Input:** `125`

**Expected Output:**

```text
Enter a three-digit number: 125
Result = 62.50
```

## 📸 Execution Screenshots

### Source Code
<img width="1917" height="1078" alt="Divide_Source_Code (2)" src="https://github.com/user-attachments/assets/f24e3f03-8f30-4135-b3d3-3479519c2236" />

### GCC Execution
 <img width="1917" height="1078" alt="GCC_Output" src="https://github.com/user-attachments/assets/6b89f2e5-f96b-4763-80a0-3d2176e1d550" />

 ### RISC-V Spike Execution
 <img width="1375" height="275" alt="Lab3_divide" src="https://github.com/user-attachments/assets/3cc60b69-035f-4496-93a8-1bd84459f149" />
 
<img width="1351" height="352" alt="RISCV_Spike_Output" src="https://github.com/user-attachments/assets/a9e4ac57-a5e9-485b-b267-e97240e27d6f" />

## 📊 Observations
- The program accepts a three-digit integer.
- The number is divided by 2.0.
- The result is displayed with two decimal places.
- Both native GCC and RISC-V Spike execution produce the same result.

## ✅ Result
Successfully compiled and executed the division program using GCC and RISC-V GCC with the Spike simulator.

## 📚 Learning Outcomes
- C program compilation and execution.
- RISC-V cross-compilation.
- RISC-V program simulation using Spike.
- Comparison of native and RISC-V execution.

## ⚡ Important Commands Used

| Command | Purpose |
|---|---|
| `ls` | Lists files and directories |
| `cd samples` | Moves into the samples directory |
| `gcc divide.c -o divide` | Compiles C program using GCC |
| `./divide` | Executes the GCC compiled program |
| `riscv64-unknown-elf-gcc divide.c -o divide_riscv` | Compiles program for RISC-V architecture |
| `spike pk divide_riscv` | Executes RISC-V program using Spike simulator |
| `ls -l divide.c divide divide_riscv` | Displays file details and permissions |

### Command Execution Flow

**Native GCC:**
```bash
gcc divide.c -o divide
./divide
```

**RISC-V GCC and Spike:**
```bash
riscv64-unknown-elf-gcc divide.c -o divide_riscv
spike pk divide_riscv
```

**Input:** 125

**Output:** 62.50

### Key Learning
Learned the basic Linux terminal commands, native GCC compilation, RISC-V cross-compilation, and program execution using the Spike simulator.

