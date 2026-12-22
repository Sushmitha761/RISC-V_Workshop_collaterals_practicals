# Assignment 2 – Student-ID-Based Pipelined Arithmetic Using TL-Verilog

<p align="center">
  <b>RTL Design | TL-Verilog | Makerchip</b>
</p>

##  Overview

This assignment focuses on designing and simulating a student-ID-based arithmetic circuit using **TL-Verilog** in the **Makerchip IDE**.

The arithmetic operation is derived from the selected numeric student ID and implemented using a two-stage pipeline. The design is verified through simulation waveforms.

##  Objectives

- Derive arithmetic operands from the selected numeric student ID.
- Implement the specified arithmetic operation using TL-Verilog.
- Design a two-stage arithmetic pipeline.
- Understand data and valid signal propagation.
- Verify the final output using Makerchip simulation.

## 🆔 Student ID and Operand Derivation

**Original Student ID:** `25EG504G07`  
**Selected Numeric ID:** `25407`

 the selected numeric ID is `25407`.
 ##  Student ID Selection

### Selection five-digit numeric ID from my original student ID


My original student ID is 25EG504G07 .

First, I excluded the alphabets `EG` and obtained the numeric sequence `2550407`.

From these digits, I selected five digits in their original order: `2, 5, 4, 0, and 7`.

Therefore, my selected five-digit numeric ID is **25407**.


##  Derive the operands 


- A = 25
- B = 4
- C = 07 = 7
- D = 2 + 5 + 4 + 0 + 7 = 18

## Arithmetic operation Selection 


Based on the last digit (7), I selected:

Y = (A × B) + C


Y = (25 × 4) + 7 = 107 (Decimal) = 6B (Hexadecimal).

| Parameter | Derivation | Value |
|---|---|---:|
| A | First two digits | 25 |
| B | Middle digit | 4 |
| C | Last two digits | 07 = 7 |
| D | Sum of all digits | 18 |

### Arithmetic Operation

Based on the last digit (7), the selected operation is:

\[
Y = (A \times B) + C
\]

Substituting the values:

\[
Y = (25 \times 4) + 7
\]

\[
Y = 100 + 7 = 107
\]

**Final Result: 107 (Decimal) = 6B (Hexadecimal)**

##  Pipeline Architecture

The design uses two arithmetic pipeline stages.

| Stage | Operation | Description |
|---|---|---|
| @0 | Input Stage | Assigns A, B, C, D and valid input |
| @1 | Multiplication | Calculates A × B |
| @2 | Addition | Adds C to the intermediate product |

### Data Flow

```text
       Input Stage (@0)
       A = 25, B = 4
       C = 7, D = 18
       valid_in = 1
              |
              v
    Multiplication Stage (@1)
       Product = A × B
       Product = 100
       valid_s1 = valid_in
              |
              v
       Addition Stage (@2)
       Y = Product + C
       Y = 107 (6B Hex)
       valid_out = valid_s1
```

##  TL-Verilog Implementation

The design is implemented using TL-Verilog in Makerchip.

**Main implementation stages:**

- Input assignment at `@0`
- Multiplication at `@1`
- Addition at `@2`
- Valid signal propagation through the pipeline
- Output verification using `*passed` and `*failed`

The complete source code is available in the `TL-Verilog-Code` folder.

## 📊 Simulation Results

The design was simulated using the Makerchip waveform viewer.

| Signal | Hexadecimal | Decimal |
|---|---:|---:|
| A | 19 | 25 |
| B | 04 | 4 |
| C | 07 | 7 |
| D | 12 | 18 |
| Product | 64 | 100 |
| Final Output Y | 6B | 107 |

### Valid Signal Verification

- `valid_in = 1`
- `valid_s1 = 1`
- `valid_out = 1`

The valid signals propagate through the pipeline stages, indicating valid input and output data.

### Waveform Observation

The simulation waveform confirms:

- Correct input operand values.
- Intermediate multiplication result of 100 (decimal).
- Final arithmetic output of 107 (decimal).
- Final output in hexadecimal as `6B`.
- Valid signal propagation through the pipeline.

The simulated output matches the theoretical calculation.

##  Verification

The output is checked using the following condition:

```tlv
*passed = $valid_out && ($y == 16'd107);
*failed = 1'b0;
```

The design passes when the output is valid and the calculated result equals 107.

##  Tools and Technologies

- **Makerchip IDE** – Design and simulation environment
- **TL-Verilog** – Hardware design language
- **Waveform Viewer** – Signal observation and verification
```

```

##  Learning Outcomes

Through this assignment, I learned:

- Student-ID-based operand derivation.
- Arithmetic hardware implementation using TL-Verilog.
- Pipeline stage organization.
- Data and valid signal propagation.
- Simulation waveform analysis.
- Verification of arithmetic outputs.

##  Conclusion

Successfully implemented and simulated a student-ID-based pipelined arithmetic design using TL-Verilog in Makerchip.

The design performs multiplication and addition in separate pipeline stages. The final output is **107 (Decimal), equivalent to 6B (Hexadecimal)**, and matches the manual calculation.

---

**Assignment:** 2 – Pipelined Arithmetic Using TL-Verilog  
**Design Tool:** Makerchip  
**Language:** TL-Verilog
