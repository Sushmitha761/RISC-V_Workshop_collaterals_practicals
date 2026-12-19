# MAKERCHIP Platform

<img width="1917" height="1078" alt="Screenshot 2026-12-19 095821" src="https://github.com/user-attachments/assets/b848919b-099c-416e-b4d0-3524a5736f13" />


# 4.1 Basic Logic Gates


Implemented and simulated fundamental logic gates using TL-Verilog.

| **Logic Gate** | **Boolean Expression** |
|:---:|:---:|
| AND | `Y = A · B` |
| OR | `Y = A + B` |
| NOT | `Y = A'` |
| NAND | `Y = (A · B)'` |
| NOR | `Y = (A + B)'` |
| XOR | `Y = A ⊕ B` |
| XNOR | `Y = (A ⊕ B)'` |

## TLV_code, Waveform Screenshots and Diagrams 

## 1. <img width="1915" height="1078" alt="Screenshot 2026-12-19 103740" src="https://github.com/user-attachments/assets/79ca731e-3c59-4341-a214-df0dd514770c" />
## 2. All gates
<img width="1917" height="1077" alt="Screenshot 2026-12-19 105200" src="https://github.com/user-attachments/assets/f9711ca3-0b44-4f70-878c-c53f1b629565" />

## 3.NAV_TLV Output locating
<img width="1915" height="1078" alt="Screenshot 2026-12-19 105756" src="https://github.com/user-attachments/assets/bbe84b14-ef19-40c7-8be1-0a39f262fb11" />
<img width="1917" height="1058" alt="Screenshot 2026-12-19 105819" src="https://github.com/user-attachments/assets/3dcce761-c46f-43f5-845c-5ce6d75f196c" />

## Diagram locating
<img width="1917" height="1078" alt="Screenshot 2026-12-19 105845" src="https://github.com/user-attachments/assets/bd755f77-89f6-4c73-b1ce-728d41f2e0ef" />
 
## Cycle count change waveform
<img width="1917" height="1068" alt="Screenshot 2026-12-19 105956" src="https://github.com/user-attachments/assets/5b29434f-4bd5-4dce-a4ee-f7e8a4eac081" />
<img width="1916" height="1078" alt="Screenshot 2026-12-19 111109" src="https://github.com/user-attachments/assets/14e7b2dc-22ae-4fc6-8e75-364bde6ce0e1" />

## Random input given to inverter waveform
<img width="1917" height="1078" alt="Screenshot 2026-12-19 111123" src="https://github.com/user-attachments/assets/1f6ea51e-b199-4faf-b177-207a2f9d769e" />

## Diagrams
<img width="1917" height="1078" alt="Screenshot 2026-12-19 105845" src="https://github.com/user-attachments/assets/f0ad7ac1-479e-438b-a7b9-8e93d0828ce5" />
<img width="1917" height="1078" alt="Screenshot 2026-12-19 111123" src="https://github.com/user-attachments/assets/5f4e0f2a-a172-4960-8933-e2661f9fec80" />


## Add of Two Input signals:

<img width="1917" height="1071" alt="Screenshot 2026-12-19 112427" src="https://github.com/user-attachments/assets/bb108750-a185-4a44-b87e-367a325422ae" />
<img width="1917" height="1077" alt="Screenshot 2026-12-19 112506" src="https://github.com/user-attachments/assets/356d64fd-4216-4056-94c1-f423bee8e370" />

## Diagram
<img width="1917" height="1078" alt="Screenshot 2026-12-19 112625" src="https://github.com/user-attachments/assets/c3844963-1023-40a3-80ef-06b5419c3d8a" />

# 4.2 Combinational Circuits

A combinational circuit is a digital logic circuit in which the output depends only on the present input values. It does not store previous input data and does not require memory elements.

Combinational circuits are designed using basic logic gates such as AND, OR, NOT, NAND, NOR, XOR, and XNOR.

## Working Principle:

The circuit receives one or more binary inputs.

Logic gates process the input combinations according to Boolean expressions.

The circuit produces the corresponding output immediately after the propagation delay.

The output changes whenever the input values change.

## Characteristics:

Output depends only on current inputs.

No memory or storage elements are required.

No feedback is needed in basic combinational circuits.

They are generally used for arithmetic and data-processing operations.

## Half Adder

<img width="1916" height="1078" alt="Screenshot 2026-12-19 113703" src="https://github.com/user-attachments/assets/c856406a-592f-486a-81b8-3d4659349ccb" />

<img width="1917" height="1078" alt="Screenshot 2026-12-19 113729" src="https://github.com/user-attachments/assets/9abf50a6-f174-404c-a73c-9f78b0459d1b" />

## Diagram
<img width="1917" height="1078" alt="Screenshot 2026-12-19 114622" src="https://github.com/user-attachments/assets/87928ce6-5981-40e8-a23f-acd4973207df" />


## Full Adder

<img width="1917" height="1078" alt="Screenshot 2026-12-19 120856" src="https://github.com/user-attachments/assets/0a0f0114-8610-4a84-9d36-36f6ce3e7b2b" />

## Diagram
<img width="1917" height="1072" alt="Screenshot 2026-12-19 114444" src="https://github.com/user-attachments/assets/8b742589-67b1-45cc-9f04-bbf3885e1d9f" />

## Alu

<img width="1600" height="807" alt="image" src="https://github.com/user-attachments/assets/d257cd7f-7a5b-463d-b9c5-9c0466c95a4d" />


## Mux and Side mux
<img width="1917" height="1078" alt="Screenshot 2026-12-19 120856" src="https://github.com/user-attachments/assets/153ca42a-bb7d-4f8c-ad75-5e381e849f2a" />

<img width="1917" height="1078" alt="Screenshot 2026-12-19 122505" src="https://github.com/user-attachments/assets/fa70cc1e-faac-4961-a746-98bc9288aab1" />

## Diagrams

<img width="1917" height="1078" alt="Screenshot 2026-12-19 122523" src="https://github.com/user-attachments/assets/2f8a881e-a2c6-4e06-b43b-81186591b14c" />

# 4.3 Sequential Circuits – Theory

A sequential circuit is a digital logic circuit in which the output depends on both the present inputs and the previous state of the circuit. Unlike combinational circuits, sequential circuits have memory elements to store information.

Sequential circuits are commonly designed using Flip-Flops, Registers, and Counters. They usually operate with a clock signal to control the timing of state changes.

## Working Principle:

The circuit receives binary input signals.

Memory elements store the previous state.

The clock signal controls when the stored state is updated.

The output depends on the current inputs and the stored state.

## Characteristics:

Output depends on present inputs and previous states.

Contains memory or storage elements.

Commonly uses a clock signal for synchronization.

Can store and update binary information.

Used in systems that require data storage and sequential operations.

## Types of Sequential Circuits:

Flip-Flops: Store one bit of binary information.

Counters: Count clock pulses and change their states in a sequence.

Registers: Store multiple bits of binary data.

## D Flip Flop
<img width="1917" height="1078" alt="Screenshot 2026-12-19 134158" src="https://github.com/user-attachments/assets/cdc18137-87f5-4479-88dc-0eb3db43a91c" />

## Count cyle from previous cycle counting

<img width="1917" height="1078" alt="Screenshot 2026-12-19 141339" src="https://github.com/user-attachments/assets/0b42b01d-3a00-48f8-af62-2f19524443b9" />

## Counter

<img width="1917" height="1078" alt="Screenshot 2026-12-19 141538" src="https://github.com/user-attachments/assets/e25b99c6-dcae-40c2-b567-0ca095834d99" />

## Up-Down Counter

<img width="1917" height="1078" alt="Screenshot 2026-12-19 145542" src="https://github.com/user-attachments/assets/1b6eff21-0e15-4632-b5a4-d12826ffa17e" />

<img width="1917" height="1078" alt="Screenshot 2026-12-19 145640" src="https://github.com/user-attachments/assets/3fbf5d38-975b-474e-81b6-9c38a443cf0d" />


##  TLV pipelines

<img width="1917" height="1078" alt="Screenshot 2026-12-19 150450" src="https://github.com/user-attachments/assets/08451fdd-0947-4ff9-8bca-0dfe95a009b3" />

<img width="1917" height="1078" alt="Screenshot 2026-12-19 150714" src="https://github.com/user-attachments/assets/c679a85a-7ded-452a-81a3-f2230a7691d1" />

## $valid

<img width="1917" height="1078" alt="Screenshot 2026-12-19 152722" src="https://github.com/user-attachments/assets/86a89122-afdc-4f8e-ab6b-cd847e93033f" />

<img width="1917" height="1078" alt="Screenshot 2026-12-19 152836" src="https://github.com/user-attachments/assets/94bcf196-7673-4c72-9294-e5f78908502b" />

## Symbols

| Symbol / Command | Description |
|---|---|
| $ | TL-Verilog signal prefix |
| \TLV | TL-Verilog code section |
| * | Verilog signal reference |
| >>1 | Previous pipeline cycle |
| >>2 | Two cycles earlier |
| = | Assignment |
| ! | Logical NOT |
| & | Bitwise AND |
| | | Bitwise OR |
| ^ | Bitwise XOR |
| ?: | Ternary operator |
| [] | Bit selection |

# `$` Sign in TL-Verilog

## Introduction

In TL-Verilog (Transaction-Level Verilog), the `$` symbol is used as a prefix to identify signals and variables declared within the TL-Verilog design.

It helps distinguish TL-Verilog signals from conventional Verilog signals and provides a structured way to describe hardware functionality.

## Purpose of the `$` Sign

1. **Signal Identification:** The `$` symbol identifies a TL-Verilog signal.
2. **Signal Declaration:** It is used when defining new signals in TL-Verilog.
3. **Signal Assignment:** It allows values and expressions to be assigned to TL-Verilog signals.
4. **Pipeline Management:** It is used with pipeline-related constructs to manage signals across different stages.
5. **Code Readability:** It makes TL-Verilog signals easier to identify and understand.

## Syntax

```verilog
$signal_name = expression;
```

## Examples

### 1. Signal Assignment

```verilog
$input = 10;
$output = $input;
```

Here:
- `$input` stores the value 10.
- `$output` receives the value of `$input`.

### 2. Arithmetic Operation

```verilog
$a = 10;
$b = 20;
$sum = $a + $b;
```

Output:
```text
$sum = 30
```

### 3. Logical Operation

```verilog
$a = 1;
$b = 0;
$result = $a & $b;
```

Output:
```text
$result = 0
```

### 4. Pipeline Signal

```verilog
$previous = >>1$current;
```

Here:
- `$current` represents the current pipeline signal.
- `>>1` refers to the previous pipeline stage.
- `$previous` receives the value from the previous stage.

## Difference Between `$` and `*`

| Symbol | Description |
|---|---|
| `$` | Identifies a TL-Verilog signal |
| `*` | References an existing Verilog signal |

Example:

```verilog
$reset = *reset;
```

Here, `$reset` is a TL-Verilog signal, while `*reset` references an existing Verilog signal.

## Important Points

- `$` is part of the TL-Verilog signal name.
- It is not a mathematical operator.
- It is not used for multiplication.
- It helps distinguish TL-Verilog signals from conventional Verilog signals.

The `$` symbol is one of the fundamental elements of TL-Verilog syntax. It is used to identify and work with TL-Verilog signals, making hardware descriptions more structured, readable, and easier to maintain.

# ✨ Beauty of TL-Verilog & Makerchip

- **Design Abstraction** – Simplifies complex hardware design.
- **Pipeline Efficiency** – Enables structured, stage-based hardware modeling.
- **Timing Abstraction** – Makes timing relationships easier to manage.
- **RTL Generation** – Translates TL-Verilog designs into Verilog RTL.
- **Interactive Simulation** – Enables quick functional testing.
- **Waveform Visualization** – Reveals signal transitions and clock-cycle behavior.
- **Hardware Visualization** – Connects code with actual circuit structures.
- **Design Verification** – Helps validate functionality before implementation.
- **Modular Design** – Encourages reusable and organized hardware development.




