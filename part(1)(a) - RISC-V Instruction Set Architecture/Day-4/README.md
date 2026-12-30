# Day 04 – Register File Detailed and Testbench

##  Introduction

In Day 4 of the RISC-V MYTH Workshop, I learned about the internal working of the Register File and its importance in processor architecture. I also studied how a testbench is used to verify the functionality of a processor.

The Register File is an important part of the processor because it stores temporary data required during instruction execution.

<img width="1245" height="661" alt="Screenshot 2026-12-25 235558" src="https://github.com/user-attachments/assets/e19a36aa-fc8e-4b2a-a2c1-9cb25c830bc4" />
<img width="1320" height="665" alt="Screenshot 2026-12-28 010720" src="https://github.com/user-attachments/assets/8d4611c9-b8e5-4b1f-ac28-c7f4be956374" />



##  Register File – Introduction

A Register File is a collection of registers inside a processor. It is used to store operands, intermediate values, and results during program execution.

The RISC-V architecture contains 32 general-purpose registers, numbered from x0 to x31.

### Features

- Contains 32 general-purpose registers.
- Each register is 32 bits wide in the RV32 architecture.
- Supports two read operations simultaneously.
- Supports one write operation.
- Register x0 always stores zero.

### Register File Architecture

The Register File used in the processor has:

- Two read ports.
- One write port.

### Read Ports

The two read ports allow the processor to read two source register values at the same time.

For example, an ADD instruction uses two source registers:

```text
ADD x10, x1, x2
```

Here:
- x1 is the first source register.
- x2 is the second source register.
- x10 is the destination register.

### Write Port

The write port is used to store the result of an instruction into the destination register.

The write operation takes place when the write enable signal is active.

## Important Register File Signals

| Signal | Function |
|---|---|
| `$rf_rd_en1` | Enables first read port |
| `$rf_rd_en2` | Enables second read port |
| `$rf_rd_index1` | Address of first source register |
| `$rf_rd_index2` | Address of second source register |
| `$rf_rd_data1` | Data from first source register |
| `$rf_rd_data2` | Data from second source register |
| `$rf_wr_en` | Enables write operation |
| `$rf_wr_index` | Destination register address |
| `$rf_wr_data` | Data to be written |

##  Register Read Operation

The register read operation retrieves data from the selected source registers.

Steps:

1. The instruction decoder identifies the source register addresses.
2. The register addresses are provided to the read ports.
3. The Register File selects the corresponding register values.
4. The data is provided to the processor for further execution.
<img width="1316" height="747" alt="Screenshot 2026-12-28 011940" src="https://github.com/user-attachments/assets/cf85843b-0ce0-4792-89e9-53583dd5b2b7" />


##  Register Write Operation

The write operation stores the result in the destination register.

Steps:

1. The destination register address is identified.
2. The processor generates the result.
3. The write enable signal controls the write operation.
4. The result is stored in the selected destination register.

Register x0 cannot be modified and always returns zero.

<img width="1336" height="737" alt="Screenshot 2026-12-28 012134" src="https://github.com/user-attachments/assets/f37e7858-b4eb-4f66-8da6-f97dd9d26ead" />


##  Instruction Memory and Register File Connection

The Instruction Memory provides the instruction to the processor.

The instruction decoder extracts:
- Source register 1 (rs1).
- Source register 2 (rs2).
- Destination register (rd).
- Opcode and function fields.

The Register File uses the source register addresses to provide operand values to the execution unit.

The result is eventually written into the destination register.

## Testbench – Introduction

A testbench is used to verify the functionality of a hardware design through simulation.

It checks whether the processor produces the expected output for a given program.

In the workshop, a test program is used to calculate the sum of numbers from 1 to 9.

## Test Program

The program calculates:

```text
1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 + 9 = 45
```

The expected result is 45.

The final result is stored in register x10.


## Testbench Passing Condition

The following condition checks whether register x10 contains the expected result.

```verilog
*passed = |cpu/xreg[10]>>5$value == (1+2+3+4+5+6+7+8+9);
*failed = 1'b0;
```
<img width="1292" height="723" alt="Screenshot 2026-12-28 012434" src="https://github.com/user-attachments/assets/ecaa2484-7bff-4e4c-871d-7475a5a3eb03" />


Explanation:

- `*passed` indicates whether the expected result is obtained.
- `cpu/xreg[10]` refers to register x10 in the processor.
- `>>5` accesses the required pipeline stage.
- `$value` accesses the register value.
- The expected result is 45.

## Simulation and Verification

The processor simulation is performed using Makerchip.

Verification steps:

1. Load the TL-Verilog design.
2. Run the simulation.
3. Observe the processor execution.
4. Check the register values.
5. Verify the final result in x10.
6. Observe the testbench passing condition.

##  Important Learning Outcomes

- Understood the internal architecture of the Register File.
- Learned the purpose of two read ports and one write port.
- Understood register read and write operations.
- Learned how instruction fields identify source and destination registers.
- Understood the purpose of a testbench.
- Learned how to verify the processor output using simulation.

##  Conclusion

Day 4 helped me understand how the Register File works inside a RISC-V processor. I learned how source registers are read, how destination registers are updated, and how the processor uses register data during instruction execution. I also understood the importance of testbench verification in checking the correctness of hardware designs.
