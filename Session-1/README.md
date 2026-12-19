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
![Source Code](<img width="1917" height="1078" alt="Divide_Source_Code (2)" src="https://github.com/user-attachments/assets/4a6948bd-668d-404c-9a84-bdcbb54780b0" />
)

### GCC Execution
![GCC Output](<img width="1917" height="1078" alt="GCC_Output" src="https://github.com/user-attachments/assets/9931c69d-bd36-4b68-b74d-ea1e428bafce" />
)

### RISC-V Spike Execution
![Spike Output](<img width="1351" height="352" alt="RISCV_Spike_Output" src="https://github.com/user-attachments/assets/faee0375-5374-4184-98c7-11c24cf29f06" />
)
<img width="1375" height="275" alt="Lab3_divide" src="https://github.com/user-attachments/assets/90988fb8-e6d2-4a6a-8092-560b604652aa" />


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

