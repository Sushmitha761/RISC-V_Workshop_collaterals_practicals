
# TL-Verilog Code – Assignment 2

##  Overview

This folder contains the TL-Verilog source code for **Student-ID-Based Pipelined Arithmetic** implemented using the Makerchip IDE.

The design performs multiplication and addition using a two-stage arithmetic pipeline.

## 🆔 Input Parameters

**Selected Numeric Student ID:** `25407`

| Parameter | Value |
|---|---:|
| A | 25 |
| B | 4 |
| C | 7 |
| D | 18 |

##  Arithmetic Operation

The selected operation is:

\[
Y = (A \times B) + C
\]

Substituting the input values:

\[
Y = (25 \times 4) + 7 = 107
\]

<img width="1486" height="1077" alt="01_TLV_Code" src="https://github.com/user-attachments/assets/e1eaf85e-be0b-486e-b5a7-3b02fac48db9" />

<img width="1491" height="1078" alt="02_TLV_Code_Continued" src="https://github.com/user-attachments/assets/0df8be3a-860f-4b05-b995-aacebb43c157" />



**Expected Output: 107 (Decimal) = 6B (Hexadecimal)**

##  Pipeline Implementation

### Stage @0 – Input Stage
- Assigns the input operands A, B, C and D.
- Sets `valid_in = 1`.

### Stage @1 – Multiplication Stage
- Performs multiplication of A and B.
- Stores the intermediate result in `product`.
- Propagates the valid signal to `valid_s1`.

### Stage @2 – Addition Stage
- Adds C to the intermediate product.
- Stores the final result in `y`.
- Propagates the valid signal to `valid_out`.

##  Important Signals

| Signal | Description |
|---|---|
| `$a` | First operand |
| `$b` | Second operand |
| `$c` | Third operand |
| `$d` | Sum of student ID digits |
| `$product` | Intermediate multiplication result |
| `$y` | Final arithmetic output |
| `$valid_in` | Input valid signal |
| `$valid_s1` | Stage 1 valid signal |
| `$valid_out` | Final output valid signal |
| `*passed` | Indicates successful output verification |
| `*failed` | Failure indicator |

##  Verification

The output verification condition is:

```tlv
*passed = $valid_out && ($y == 16'd107);
*failed = 1'b0;
```

The design passes when the output is valid and equal to 107.

## 📊 Expected Results

| Signal | Expected Value |
|---|---:|
| Product | 64 (Hex) |
| Final Output Y | 6B (Hex) |
| valid_in | 1 |
| valid_s1 | 1 |
| valid_out | 1 |

##  Tool Used

- Makerchip IDE
- TL-Verilog
- Waveform Viewer

##  Conclusion

The TL-Verilog implementation successfully performs the selected arithmetic operation using two pipeline stages. The simulated final output matches the manually calculated result of 107 (Decimal), equivalent to 6B (Hexadecimal).

