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
Working Principle:

The circuit receives one or more binary inputs.

Logic gates process the input combinations according to Boolean expressions.

The circuit produces the corresponding output immediately after the propagation delay.

The output changes whenever the input values change.

Characteristics:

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

## Mux and Side mux
<img width="1917" height="1078" alt="Screenshot 2026-12-19 120856" src="https://github.com/user-attachments/assets/153ca42a-bb7d-4f8c-ad75-5e381e849f2a" />

<img width="1917" height="1078" alt="Screenshot 2026-12-19 122505" src="https://github.com/user-attachments/assets/fa70cc1e-faac-4961-a746-98bc9288aab1" />

## Diagrams

<img width="1917" height="1078" alt="Screenshot 2026-12-19 122523" src="https://github.com/user-attachments/assets/2f8a881e-a2c6-4e06-b43b-81186591b14c" />

# 4.3 Sequential Circuits – Theory

A sequential circuit is a digital logic circuit in which the output depends on both the present inputs and the previous state of the circuit. Unlike combinational circuits, sequential circuits have memory elements to store information.

Sequential circuits are commonly designed using Flip-Flops, Registers, and Counters. They usually operate with a clock signal to control the timing of state changes.

Working Principle:

The circuit receives binary input signals.

Memory elements store the previous state.

The clock signal controls when the stored state is updated.

The output depends on the current inputs and the stored state.

Characteristics:

Output depends on present inputs and previous states.

Contains memory or storage elements.

Commonly uses a clock signal for synchronization.

Can store and update binary information.

Used in systems that require data storage and sequential operations.

Types of Sequential Circuits:

Flip-Flops: Store one bit of binary information.

Counters: Count clock pulses and change their states in a sequence.

Registers: Store multiple bits of binary data.

## D Flip Flop
<img width="1917" height="1078" alt="Screenshot 2026-12-19 134158" src="https://github.com/user-attachments/assets/cdc18137-87f5-4479-88dc-0eb3db43a91c" />

## Count cyle from previous cycle counting

<img width="1917" height="1078" alt="Screenshot 2026-12-19 141339" src="https://github.com/user-attachments/assets/0b42b01d-3a00-48f8-af62-2f19524443b9" />

## Counter

<img width="1917" height="1078" alt="Screenshot 2026-12-19 141538" src="https://github.com/user-attachments/assets/e25b99c6-dcae-40c2-b567-0ca095834d99" />




