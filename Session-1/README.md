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
![Source Code](images/divide_source_code.png)

### GCC Execution
![GCC Output](images/gcc_output.png)

### RISC-V Spike Execution
![Spike Output](images/riscv_spike_output.png)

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

