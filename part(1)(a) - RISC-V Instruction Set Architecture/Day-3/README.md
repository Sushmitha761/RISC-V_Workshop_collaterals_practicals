# Day 3: Digital Logic Design Using Makerchip and TL-Verilog

## Introduction

Digital logic design is one of the fundamental areas of Electronics and Computer Engineering. It deals with designing digital circuits that process information using binary values (0 and 1).

Day 3 of the RISC-V MYTH Workshop focuses on understanding digital logic concepts and implementing them using TL-Verilog in the Makerchip IDE.

The session covers four important areas:

1. Combinational Logic
2. Sequential Logic
3. Pipelined Logic
4. Validity using `when` Conditions

These concepts are essential for understanding how digital systems, processors and hardware architectures are designed.

---

# Skill 1: Combinational Logic

## 1.1 Introduction to Combinational Logic

Combinational logic is a type of digital circuit in which the output depends only on the present input values.

These circuits do not store previous information. Whenever the input changes, the output changes according to the logic function.

A combinational circuit can be represented as:

`Output = f(Input)`

Combinational circuits are widely used in arithmetic operations, data selection, comparison and decision-making circuits.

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

## 1.3 Basic MUX Implementation

A Multiplexer (MUX) is a combinational circuit that selects one input from multiple input signals and forwards the selected input to a single output.

The selection is controlled by select lines.

For example, a 2:1 MUX has:
- Two data inputs (I0 and I1)
- One select input (S)
- One output (Y)

Its output equation is:

`Y = S' I0 + S I1`

When S = 0, the output is I0.

When S = 1, the output is I1.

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

## 1.5 Combinational Calculator Lab

The combinational calculator lab demonstrates how different arithmetic and logical operations can be selected using control signals.

A calculator design generally uses:
- Input operands.
- An operation code.
- Arithmetic or logical expressions.
- Selection logic to generate the output.

The operation code determines which calculation is performed.

**Important Correction:** For the MUX select expressions in the workshop, use the comparison syntax:

`($op[1:0] == 2'b00)`

This checks whether the lower two bits of the operation code are equal to binary `00`.

---

# Skill 2: Sequential Logic

## 2.1 Introduction to Sequential Logic

Sequential logic is a type of digital circuit in which the output depends on both the present inputs and the previous state of the circuit.

Unlike combinational circuits, sequential circuits contain memory elements that store information.

Their operation is commonly controlled by a clock signal.

A simplified representation is:

`Next State = f(Present State, Inputs)`

`Output = g(Present State, Inputs)`

Sequential circuits are essential in processors, digital controllers, counters and memory systems.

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

# Skill 3: Pipelined Logic

## 3.1 Introduction to Pipelined Logic

Pipelining is a technique used in digital system design in which a complex operation is divided into smaller stages.

Each stage performs a specific part of the overall operation. Intermediate results are transferred between stages, generally using registers.

Instead of waiting for one operation to finish completely before starting another, pipelining allows multiple operations to be processed simultaneously at different stages.

This improves the throughput of a digital system.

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

## 3.7 Two-Cycle Calculator Lab

A two-cycle calculator divides its computation into two clock-cycle stages.

Instead of completing the entire operation in one stage, the design performs part of the calculation in the first cycle and completes the remaining operation in the next cycle.

This lab helps demonstrate how intermediate data is transferred between pipeline stages and how the final output is generated.

## 3.8 Experiment: Pipelined 35×35 Multiplier

This experiment explores the implementation of a 35×35-bit multiplier using a pipelined architecture.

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

In a pipeline, data may move through different stages even when some cycles do not contain meaningful input data.

A validity signal indicates whether the data associated with a particular transaction should be considered meaningful.

It helps distinguish useful data from invalid or unused pipeline information.

Validity is especially important in processor pipelines and data-processing systems.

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

**Important Workshop Correction:**

A default recirculation of `$out` must be provided in the output multiplexer. This is necessary because memory operations must retain the existing output value. It also provides a safe default behavior for illegal operation inputs such as 6 and 7.

## 4.7 Visual Debugging

Visual debugging helps understand the behavior of a hardware design by observing its signals and data flow.

Makerchip provides visualization and waveform facilities that help identify:
- Signal value changes.
- Pipeline stage behavior.
- Validity propagation.
- Intermediate calculation results.
- Incorrect outputs and unexpected behavior.

This is useful for debugging TL-Verilog designs and understanding how hardware operates over time.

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

# Conclusion

Day 3 provided an opportunity to understand how fundamental digital logic concepts are used in practical hardware design.

Starting from basic logic gates and multiplexers, the workshop progressed towards sequential circuits, pipelined computations and validity-based designs.

The Makerchip IDE and TL-Verilog helped connect theoretical concepts with hardware implementation and simulation.

These concepts form an important foundation for understanding processor datapaths, digital systems and RISC-V CPU architecture.
