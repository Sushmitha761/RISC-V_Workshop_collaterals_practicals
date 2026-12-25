# Day 3: Digital Logic Design Using Makerchip and TL-Verilog

## Introduction

Digital logic design is one of the fundamental areas of Electronics and Computer Engineering. It deals with designing digital circuits that process information using binary values (0 and 1).

Day 3 of the RISC-V MYTH Workshop focuses on understanding digital logic concepts and implementing them using TL-Verilog in the Makerchip IDE.

The session covers four important areas:

1. Combinational Logic
2. Sequential Logic
3. Pipelined Logic
4. Validity using `when` Conditions

<img width="1202" height="581" alt="Screenshot 2026-12-25 211842" src="https://github.com/user-attachments/assets/479c8d02-f009-45c5-8c27-c54a8b459cb4" />



These concepts are essential for understanding how digital systems, processors and hardware architectures are designed.

---

# Skill 1: Combinational Logic

## 1.1 Introduction to Combinational Logic

Combinational logic is a type of digital circuit in which the output depends only on the present input values.

These circuits do not store previous information. Whenever the input changes, the output changes according to the logic function.

A combinational circuit can be represented as:

`Output = f(Input)`

Combinational circuits are widely used in arithmetic operations, data selection, comparison and decision-making circuits.


<img width="1325" height="702" alt="Screenshot 2026-12-25 214730" src="https://github.com/user-attachments/assets/f30494cc-ca37-4495-8b50-c4d32d4813ad" />

<img width="1310" height="682" alt="Screenshot 2026-12-25 214749" src="https://github.com/user-attachments/assets/34f1beea-9e77-4a7c-bec5-5c5c5c84e0f5" />


## 1.2 Introduction to Logic Gates

Logic gates are the basic building blocks of digital electronics. They perform logical operations on one or more binary inputs and produce a single binary output.

The basic logic gates are:

### AND Gate

The AND gate produces an output of 1 only when all its inputs are 1.

Boolean expression:

`Y = A . B`

### OR Gate

The OR gate produces an output of 1 when at least one input is 1.

Boolean expression:

`Y = A + B`

### NOT Gate

The NOT gate produces the complement of its input. It converts 0 to 1 and 1 to 0.

Boolean expression:

`Y = A'`

### NAND Gate

The NAND gate is the complement of the AND gate. Its output is 0 only when all inputs are 1.

Boolean expression:

`Y = (A . B)'`

### NOR Gate

The NOR gate is the complement of the OR gate. Its output is 1 only when all inputs are 0.

Boolean expression:

`Y = (A + B)'`

### XOR Gate

The XOR gate produces an output of 1 when its two inputs are different.

Boolean expression:

`Y = A ⊕ B`

### XNOR Gate

The XNOR gate produces an output of 1 when both inputs are equal.

Boolean expression:

`Y = (A ⊕ B)'`

### Truth Table of Basic Logic Gates

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

**Importance:** Logic gates are used to construct complex digital circuits such as adders, multiplexers, comparators, registers and processor datapaths.

<img width="1311" height="678" alt="Screenshot 2026-12-25 211941" src="https://github.com/user-attachments/assets/4af79194-3c50-4448-a80d-c329992478d0" />

<img width="1302" height="626" alt="Screenshot 2026-12-25 212045" src="https://github.com/user-attachments/assets/e18527d5-12ab-436d-a98d-3b0224070a04" />


<img width="1308" height="680" alt="Screenshot 2026-12-25 212119" src="https://github.com/user-attachments/assets/709b30cc-09f8-4fbc-a81a-1386d40a01e6" />

<img width="1301" height="686" alt="Screenshot 2026-12-25 212243" src="https://github.com/user-attachments/assets/537e8cff-d1eb-4ac1-a8fa-28c50aeb5f98" />


## 1.3 Basic MUX Implementation

A Multiplexer (MUX) is a combinational circuit that selects one input from multiple input signals and forwards the selected input to a single output.


<img width="1307" height="692" alt="Screenshot 2026-12-25 212326" src="https://github.com/user-attachments/assets/785d73d6-8842-48ab-9c93-3e60825011e8" />


The selection is controlled by select lines.

For example, a 2:1 MUX has:
- Two data inputs (I0 and I1)
- One select input (S)
- One output (Y)

Its output equation is:

`Y = S' I0 + S I1`

When S = 0, the output is I0.

When S = 1, the output is I1.


<img width="1240" height="710" alt="Screenshot 2026-12-25 212454" src="https://github.com/user-attachments/assets/dd176f8c-af5b-4312-ab24-22f405b7c3b0" />



### Applications of Multiplexers

- Selecting data from multiple sources.
- Data routing in processors.
- Selecting arithmetic and logical operations.
- Implementing control logic.
- Reducing the number of required connections.

## 1.4 Introduction to Makerchip

Makerchip is an online platform used for designing, simulating and visualizing digital hardware.

It supports TL-Verilog, which provides a convenient way to describe hardware designs using pipeline-oriented constructs.

The Makerchip environment helps designers:
- Write and edit TL-Verilog code.
- Simulate digital circuits.
- Observe signal values.
- View circuit diagrams.
- Debug hardware designs using waveforms.


<img width="1917" height="892" alt="Screenshot 2026-12-25 212648" src="https://github.com/user-attachments/assets/6f9ed3ee-5569-4aa7-9b28-74f9e9eb4cf7" />


<img width="1917" height="916" alt="Screenshot 2026-12-25 212721" src="https://github.com/user-attachments/assets/01573dd9-c81b-4047-8bea-b0ab866adea3" />




## 1.5 Combinational Calculator Lab

The combinational calculator lab demonstrates how different arithmetic and logical operations can be selected using control signals.

A calculator design generally uses:
- Input operands.
- An operation code.
- Arithmetic or logical expressions.
- Selection logic to generate the output.

The operation code determines which calculation is performed.


<img width="1342" height="717" alt="Screenshot 2026-12-25 214937" src="https://github.com/user-attachments/assets/ada42d13-72bc-4de5-83b8-533f1719c2ab" />


**Important Correction:** For the MUX select expressions in the workshop, use the comparison syntax:

`($op[1:0] == 2'b00)`

This checks whether the lower two bits of the operation code are equal to binary `00`.

---
## TLV code:

<img width="1917" height="1073" alt="Screenshot 2026-12-25 214218" src="https://github.com/user-attachments/assets/6b0dd6a6-1110-44ba-b96d-4385ef63445e" />


<img width="1917" height="1077" alt="Screenshot 2026-12-25 214236" src="https://github.com/user-attachments/assets/6ea23ecd-bc9c-4b02-9e06-34818811c6e2" />


<img width="1917" height="1078" alt="Screenshot 2026-12-25 214253" src="https://github.com/user-attachments/assets/4d1bc56f-54df-45d6-bdb9-14611a6e3381" />

## Wveform:

<img width="1553" height="925" alt="Screenshot 2026-12-25 214135" src="https://github.com/user-attachments/assets/00f88bfb-b25b-44d2-bf2d-65159880ab95" />


## Pipeline Architecture:


<img width="1541" height="937" alt="Screenshot 2026-12-25 214117" src="https://github.com/user-attachments/assets/fbf758e7-4494-4165-9159-3a9587e67179" />


# Skill 2: Sequential Logic

## 2.1 Introduction to Sequential Logic

Sequential logic is a type of digital circuit in which the output depends on both the present inputs and the previous state of the circuit.


<img width="1311" height="681" alt="Screenshot 2026-12-25 215025" src="https://github.com/user-attachments/assets/f348f493-3a5f-4a7b-a02d-49c006a8e6af" />


Unlike combinational circuits, sequential circuits contain memory elements that store information.

Their operation is commonly controlled by a clock signal.

A simplified representation is:

`Next State = f(Present State, Inputs)`

`Output = g(Present State, Inputs)`


<img width="1298" height="677" alt="Screenshot 2026-12-25 215220" src="https://github.com/user-attachments/assets/20f3bcf8-7dd4-41a2-a3b1-0594db34bc30" />

Sequential circuits are essential in processors, digital controllers, counters and memory systems.


<img width="1321" height="702" alt="Screenshot 2026-12-25 215420" src="https://github.com/user-attachments/assets/102c2400-7b72-4bde-bcf5-18f0af7bfd31" />

##  Fibonacci Series - Reset example for sequential circuit


<img width="1310" height="685" alt="Screenshot 2026-12-25 215442" src="https://github.com/user-attachments/assets/e6fa1413-340b-4ed8-aa27-6ef77249ce63" />

## 2.2 Difference Between Combinational and Sequential Logic

| Combinational Logic | Sequential Logic |
|---|---|
| Output depends on present inputs. | Output depends on present inputs and previous state. |
| Does not store previous state. | Stores information using memory elements. |
| Generally does not require a clock. | Commonly uses a clock signal. |
| Examples: MUX, adder, decoder. | Examples: Counter, register, shift register. |

## 2.3 Introduction to Clock Signals

A clock is a periodic signal used to synchronize operations in digital circuits.

It alternates between logic 0 and logic 1.

In synchronous sequential circuits, state updates generally occur at a particular clock edge, such as the rising edge or falling edge.

Clock signals help ensure that different parts of a digital system operate in a coordinated manner.

## 2.4 Counter Lab

A counter is a sequential circuit that changes its stored value according to clock events.

A simple binary up-counter increments its value by one on each active clock edge.

<img width="1315" height="672" alt="Screenshot 2026-12-25 215600" src="https://github.com/user-attachments/assets/b62e6651-9bb3-4ee9-ade4-95d5754407e1" />


<img width="1305" height="697" alt="Screenshot 2026-12-25 215710" src="https://github.com/user-attachments/assets/b004432c-39a7-4130-8615-6ce23f4fe265" />

Example:

| Clock Cycle | Counter Output |
|---|---|
| Initial | 000 |
| 1 | 001 |
| 2 | 010 |
| 3 | 011 |
| 4 | 100 |

Counters are used in:
- Digital clocks.
- Frequency dividers.
- Event counting.
- Timers.
- Control circuits.

Through the counter lab, the relationship between clock cycles and stored values can be understood.

## 2.5 Sequential Calculator Lab

A sequential calculator performs operations across clock cycles and uses stored state to maintain information.

Unlike a purely combinational calculator, a sequential calculator can retain values and update its state during successive clock cycles.

This experiment helps demonstrate how arithmetic operations can be combined with sequential state management.

**Applications:**
- Processor arithmetic units.
- Digital controllers.
- Stateful computation systems.
- Hardware systems requiring stored intermediate values.

---

<img width="1306" height="690" alt="Screenshot 2026-12-25 215819" src="https://github.com/user-attachments/assets/4c4c7537-2e4e-4037-bd67-2312b6e1facf" />

# Skill 3: Pipelined Logic

## 3.1 Introduction to Pipelined Logic

Pipelining is a technique used in digital system design in which a complex operation is divided into smaller stages.

Each stage performs a specific part of the overall operation. Intermediate results are transferred between stages, generally using registers.

Instead of waiting for one operation to finish completely before starting another, pipelining allows multiple operations to be processed simultaneously at different stages.

This improves the throughput of a digital system.


<img width="1318" height="678" alt="Screenshot 2026-12-25 215932" src="https://github.com/user-attachments/assets/bdaa60aa-fda5-4722-9920-e27f89d3554b" />


## Lab practical in Makerchip IDE for example of Pipelined(Pythagora's Theorm)
### TLV code:

<img width="1911" height="951" alt="Screenshot 2026-12-25 220744" src="https://github.com/user-attachments/assets/6d985db6-a38c-47c9-9935-264cf4f2c9be" />

### Pipeline Architecture


<img width="1917" height="1078" alt="Screenshot 2026-12-25 221401" src="https://github.com/user-attachments/assets/6e55f110-180b-4841-815e-1ac98022550c" />

### Waveform

<img width="1917" height="1078" alt="Screenshot 2026-12-25 221414" src="https://github.com/user-attachments/assets/5f3cf62a-9a95-48b3-8199-704e767ad38a" />

### shifting is done at 4 @0 stage:

<img width="1917" height="1078" alt="Screenshot 2026-12-25 221946" src="https://github.com/user-attachments/assets/02c49402-4557-4c4d-9c62-029ac8ef6616" />

<img width="1172" height="926" alt="Screenshot 2026-12-25 221743" src="https://github.com/user-attachments/assets/0d5bfe06-63a5-43ec-88a0-e51a949ec95a" />

### shifting is done at 12 @0 stage:

<img width="1917" height="1078" alt="Screenshot 2026-12-25 222043" src="https://github.com/user-attachments/assets/4c4e97d0-7a26-42d0-9951-cfcb16e7396d" />


## 3.2 Pipeline Stages

A pipeline is divided into stages, with each stage performing a portion of the computation.

For example, a four-stage pipeline can be represented as:

`Input → Stage 1 → Stage 2 → Stage 3 → Stage 4 → Output`

Each stage processes its assigned operation and passes the result to the next stage.

Pipeline registers store intermediate results between stages.

## 3.3 Pipelining and Retiming

Retiming is a technique in which registers are repositioned across combinational logic while preserving the functional behavior of the circuit.

The purpose is to improve the timing distribution between pipeline stages.

A well-balanced pipeline helps reduce the maximum combinational delay within an individual stage.

This is useful when designing high-speed digital circuits.

<img width="1297" height="682" alt="Screenshot 2026-12-25 220003" src="https://github.com/user-attachments/assets/3d00e53a-8c86-4838-bfc9-7019decb604f" />


## 3.4 Advantages of Pipelining

**1. Improved Throughput**

Multiple operations can be active in different pipeline stages at the same time.

**2. Reduced Stage Delay**

A large computation is divided into smaller operations, reducing the amount of combinational logic handled by each stage.

**3. Better Timing Management**

Pipeline stages help organize the computation and manage timing constraints.

**4. Efficient Hardware Processing**

Pipelining is widely used in processor architectures to improve instruction processing performance.

*Note: Pipelining improves throughput, but it does not necessarily reduce the latency of an individual operation. It also introduces pipeline registers and control considerations.*

## 3.5 Pipeline Demonstration in Makerchip

In Makerchip, pipeline behavior can be explored using TL-Verilog pipeline stages.

The pipeline diagram helps visualize how signals and computations are distributed across stages.

The waveform viewer helps observe how data moves through the stages over successive clock cycles.

This makes it easier to understand the relationship between input data, intermediate results and final outputs.


<img width="1312" height="681" alt="Screenshot 2026-12-25 220021" src="https://github.com/user-attachments/assets/8d75caee-0619-4d7b-9848-f6c8d1266b9f" />

## SystemVerilog vs. TL-Verilog

<img width="1293" height="677" alt="Screenshot 2026-12-25 220045" src="https://github.com/user-attachments/assets/f430bf18-775d-4413-ac0e-c9cb4cd7d404" />


<img width="1307" height="741" alt="Screenshot 2026-12-25 220121" src="https://github.com/user-attachments/assets/f37974c8-dda5-47b5-b606-348c9756628d" />


<img width="1240" height="745" alt="Screenshot 2026-12-25 220352" src="https://github.com/user-attachments/assets/da3f0f58-a742-4f6c-91b6-9e767d20e84d" />

<img width="1308" height="687" alt="Screenshot 2026-12-25 220419" src="https://github.com/user-attachments/assets/8306ddbd-c4b9-4b7e-b2ef-af02f7cd40ac" />

## Fibonacci Series in a Pipeline

<img width="1310" height="682" alt="Screenshot 2026-12-25 222342" src="https://github.com/user-attachments/assets/b9da7b35-60d4-4f75-b2e1-e7ac020e154b" />



## 3.6 Error Conditions Within Computation Pipeline

In a pipelined design, computations take place across multiple stages. Therefore, checking the correctness of intermediate and final results is important.

An error condition can be used to detect when the computed result does not match the expected result.

For example, a calculated output can be compared with an independently generated reference result.

If both values differ, an error condition can be activated.

Error checking helps identify:
- Incorrect arithmetic operations.
- Incorrect intermediate calculations.
- Data propagation problems.
- Unexpected output values.

<img width="1308" height="596" alt="Screenshot 2026-12-25 222817" src="https://github.com/user-attachments/assets/001dd4f7-faff-451a-91c2-493258d2bcdf" />

## Counter and Calculator in Pipeline

<img width="1308" height="682" alt="Screenshot 2026-12-25 222916" src="https://github.com/user-attachments/assets/a3bce48a-8a22-4e95-9567-79061c1e2ec8" />


## 3.7 Two-Cycle Calculator Lab

A two-cycle calculator divides its computation into two clock-cycle stages.

Instead of completing the entire operation in one stage, the design performs part of the calculation in the first cycle and completes the remaining operation in the next cycle.

This lab helps demonstrate how intermediate data is transferred between pipeline stages and how the final output is generated.

<img width="1311" height="677" alt="Screenshot 2026-12-25 223026" src="https://github.com/user-attachments/assets/157171ba-e7ff-4319-93c8-0af83d61b049" />

<img width="1428" height="742" alt="Screenshot 2026-12-25 232151" src="https://github.com/user-attachments/assets/7be1342f-4933-4394-9167-c5dcd153b84c" />


## 3.8 Experiment: Pipelined 35×35 Multiplier

This experiment explores the implementation of a 35×35-bit multiplier using a pipelined architecture.


<img width="1027" height="885" alt="Screenshot 2026-12-25 214402" src="https://github.com/user-attachments/assets/51d06ec6-a17b-495b-828e-0ca4588f7117" />


### Working Principle

The two input operands are divided into smaller portions. Their partial products are calculated separately and then combined to obtain the final multiplication result.

If:

`A = A_H × 2^17 + A_L`

`B = B_H × 2^17 + B_L`

Then:

`A × B = (A_H × B_H) × 2^34 + (A_H × B_L + A_L × B_H) × 2^17 + (A_L × B_L)`

This mathematical decomposition allows the multiplication to be performed using smaller partial-product operations.

### Pipeline Implementation

The partial products are processed through multiple pipeline stages.

- Lower portions are multiplied.
- Cross-products are calculated.
- Upper portions are multiplied.
- Intermediate products are added.
- Final partial products are combined.

The final result is represented as a 70-bit output.

### Verification

The pipelined multiplication result is compared with a direct multiplication result.

This comparison helps verify whether the partial-product implementation produces the correct answer.

The Makerchip waveform and pipeline diagram help observe intermediate signals and the final result.

### What This Experiment Demonstrates

- Large arithmetic operations can be divided into smaller computations.
- Partial products can be processed in separate stages.
- Pipeline stages transfer intermediate results.
- The final output can be checked against an independent reference calculation.

---

# Skill 4: Validity (When Conditions)

## 4.1 Introduction to Validity

Validity is an important concept in pipeline-based hardware design.

<img width="1315" height="661" alt="Screenshot 2026-12-25 223401" src="https://github.com/user-attachments/assets/f506d6ef-001b-43bf-b604-8cc48863b2cd" />


In a pipeline, data may move through different stages even when some cycles do not contain meaningful input data.

A validity signal indicates whether the data associated with a particular transaction should be considered meaningful.

It helps distinguish useful data from invalid or unused pipeline information.

Validity is especially important in processor pipelines and data-processing systems.

## Clock Gating

<img width="1312" height="658" alt="Screenshot 2026-12-25 223554" src="https://github.com/user-attachments/assets/3e04e958-1c98-464e-bc2c-281e07b948e9" />



## 4.2 Advantages of Validity

- Identifies meaningful data in a pipeline.
- Helps control when an operation should be performed.
- Avoids treating invalid data as a valid computation.
- Supports organized data flow between pipeline stages.
- Helps build reliable hardware designs.

## 4.3 When Conditions in TL-Verilog

The `when` construct in TL-Verilog is used to conditionally enable logic based on a specified condition.

It allows particular operations to be associated with conditions.

This is useful when a computation should take place only when the required control or validity condition is satisfied.

For example, a logic operation can be associated with a valid transaction rather than being treated as meaningful during every cycle.

## 4.4 Total Distance Logic Using When Conditions

The workshop demonstrates total distance logic using `when` conditions.

The idea is to perform an accumulation operation when the required condition is satisfied.

For example, if distance values arrive over multiple cycles, the system can accumulate the valid distance values to obtain the total distance.

A simplified mathematical representation is:

`Total Distance = Sum of Valid Distance Values`

The `when` condition helps control when the distance value should contribute to the total.

This demonstrates how conditional execution can be used in a pipeline-based design.

## 4.5 Calculator with Validity

A calculator with validity combines arithmetic operations with validity-based control.

The validity condition determines whether the calculator should process a particular input transaction.

The operation code identifies which arithmetic operation is required.

This approach helps ensure that the calculator processes meaningful inputs and maintains proper data flow.

The workshop also introduces reference solutions and visual debugging to help understand and verify the implementation.

## 4.6 Calculator with Single-Value Memory

A single-value memory stores one value that can be reused in subsequent calculations.

In a calculator, memory operations allow a value to be stored and used later instead of entering the same value repeatedly.

The output logic must also preserve the previous output when a memory operation does not generate a new result.

This is called retaining or recirculating the previous output value.

<img width="1306" height="658" alt="Screenshot 2026-12-25 235042" src="https://github.com/user-attachments/assets/2ebb8caf-a7d2-4806-9979-7b397f4048fb" />


## Hierarchy


<img width="1311" height="662" alt="Screenshot 2026-12-25 235153" src="https://github.com/user-attachments/assets/583fb746-5f6f-4622-9c62-6ccc215b50ca" />


## 4.7 Visual Debugging

Visual debugging helps understand the behavior of a hardware design by observing its signals and data flow.

Makerchip provides visualization and waveform facilities that help identify:
- Signal value changes.
- Pipeline stage behavior.
- Validity propagation.
- Intermediate calculation results.
- Incorrect outputs and unexpected behavior.

This is useful for debugging TL-Verilog designs and understanding how hardware operates over time.

# All Tutorials Examples in Day-3 labwork 

<img width="957" height="976" alt="image" src="https://github.com/user-attachments/assets/04d692b7-be62-4ee0-974c-d82ef8d61161" />

- ##  Makerchip

 <img width="1917" height="892" alt="Screenshot 2026-12-25 212648" src="https://github.com/user-attachments/assets/09927d06-55fb-4a26-88be-0942456c76e7" />
 
<img width="1917" height="916" alt="Screenshot 2026-12-25 212721" src="https://github.com/user-attachments/assets/7d0f9bf2-1765-414b-b155-0a7b65a945aa" />

## Combo-Logic 
<img width="1917" height="1078" alt="Screenshot 2026-12-25 224050" src="https://github.com/user-attachments/assets/5f09b7de-e2c8-4d33-a4f8-85efa5d34e23" />

<img width="1917" height="1078" alt="Screenshot 2026-12-25 233540" src="https://github.com/user-attachments/assets/b9bebd57-7fc1-40e0-a2ea-1e09cf834e41" />
<img width="1917" height="1073" alt="Screenshot 2026-12-25 233550" src="https://github.com/user-attachments/assets/4d647ab6-eb96-4b38-9f6b-925490f84312" />

<img width="1917" height="1078" alt="Screenshot 2026-12-25 224144" src="https://github.com/user-attachments/assets/97948cd7-7695-48ba-957e-d48cd1555dea" />
<img width="1917" height="1078" alt="Screenshot 2026-12-25 224226" src="https://github.com/user-attachments/assets/900f6296-d598-48fd-80f0-882af9af6e5f" />



<img width="1917" height="1078" alt="Screenshot 2026-12-25 233617" src="https://github.com/user-attachments/assets/404a618a-d95c-4f70-8090-700a3a637ccf" />
<img width="1917" height="1078" alt="Screenshot 2026-12-25 233630" src="https://github.com/user-attachments/assets/76990de4-8cb5-489d-8726-8ead58e7be57" />

<img width="1917" height="1077" alt="Screenshot 2026-12-25 233707" src="https://github.com/user-attachments/assets/5e2d37d2-85ad-4d67-ba4b-95e770516d05" />
<img width="1917" height="1078" alt="Screenshot 2026-12-25 233715" src="https://github.com/user-attachments/assets/9d62dc8f-8a2f-4efd-97e0-06c363b2026c" />


<img width="1917" height="1078" alt="Screenshot 2026-12-25 233858" src="https://github.com/user-attachments/assets/6c836dc6-8a46-4cb2-a536-d0e6b6828298" />


<img width="1915" height="1078" alt="Screenshot 2026-12-25 233907" src="https://github.com/user-attachments/assets/4830a240-821f-4849-9d49-463bce1e974b" />
<img width="1917" height="1078" alt="Screenshot 2026-12-25 234055" src="https://github.com/user-attachments/assets/40cb6669-45ea-4dcc-b547-83cddbb45c92" />


<img width="1917" height="1078" alt="Screenshot 2026-12-25 234308" src="https://github.com/user-attachments/assets/82232c9f-d8f2-4160-bb91-cd9d3168bff3" />
<img width="1917" height="1078" alt="Screenshot 2026-12-25 234414" src="https://github.com/user-attachments/assets/cc730864-3f9f-48e1-ae36-5d9d7ed4470d" />


<img width="1916" height="1076" alt="Screenshot 2026-12-25 234659" src="https://github.com/user-attachments/assets/0e6b8229-400b-4034-a6b1-9329acc5ef44" />
<img width="1917" height="1078" alt="Screenshot 2026-12-25 234647" src="https://github.com/user-attachments/assets/ac3c34f1-1184-4e8d-bb57-2cb22dcac6ed" />



---

# Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Makerchip IDE | Writing and simulating hardware designs |
| TL-Verilog | Describing digital hardware and pipeline behavior |
| Waveform Viewer | Observing signal changes over time |
| Pipeline Visualization | Understanding pipeline stages and data flow |

# Overall Learning Outcomes

After completing Day 3, the following concepts were explored:

1. Basic logic gates and Boolean operations.
2. Combinational circuit design and multiplexers.
3. Sequential logic and clock-based operations.
4. Counter and sequential calculator implementation.
5. Pipelining, pipeline stages and retiming.
6. Partial-product multiplication.
7. Error detection and result verification.
8. Validity and conditional execution using `when`.
9. Single-value memory operations.
10. Waveform analysis and visual debugging.

# ACHIEVEMENT Certificate of all tutorials:

<img width="1917" height="1078" alt="Screenshot 2026-12-25 234812" src="https://github.com/user-attachments/assets/a557585d-2d6e-4a49-b30e-a57109f5d5f8" />


# Conclusion

Day 3 provided an opportunity to understand how fundamental digital logic concepts are used in practical hardware design.

Starting from basic logic gates and multiplexers, the workshop progressed towards sequential circuits, pipelined computations and validity-based designs.

The Makerchip IDE and TL-Verilog helped connect theoretical concepts with hardware implementation and simulation.

These concepts form an important foundation for understanding processor datapaths, digital systems and RISC-V CPU architecture.
