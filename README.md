# Basic Logic Gates in Verilog

A clean Verilog HDL implementation and testbench simulation of the seven fundamental digital logic gates (**AND**, **OR**, **NOT**, **NAND**, **NOR**, **XOR**, and **XNOR**) inside a single combinational module (`basic_gates`), compiled and verified using Icarus Verilog.

---

## Tech Stack

| Component | Technology |
| --- | --- |
| **Hardware Description Language** | Verilog HDL |
| **Compiler** | Icarus Verilog (`iverilog`) |
| **Simulation Runtime** | VVP (`vvp`) |
| **Design File** | `module.v` (`basic_gates`) |
| **Testbench File** | `testbench.v` (`basic_gates_tb`) |

---

## Project Structure

```text
basic_gates_byverilog/
├── assets/
│   ├── logic_gates_symbols.jpg   # ANSI & IEC logic gate symbols reference
│   └── simulation_output.png     # Terminal simulation output screenshot
├── module.v                      # Verilog module implementing all 7 basic gates
├── testbench.v                   # Testbench testing all 2-bit input combinations
├── simulator                     # Compiled VVP simulation executable
└── README.md                     # Project documentation
```

---

## Logic Gate Symbols (ANSI & IEC)

![ANSI and IEC Logic Gate Symbols](assets/logic_gates_symbols.jpg)

---

## Gate Descriptions & Logic

The `basic_gates` module in `module.v` takes two 1-bit inputs (`A`, `B`) and continuously drives seven 1-bit outputs using Verilog dataflow (`assign`) statements.

### 1. AND Gate (`AND_OUT = A & B`)
- **Logic:** Outputs `1` (HIGH) **only when both** inputs `A` and `B` are `1`. Otherwise, the output is `0`.
- **Boolean Expression:** $X = A \cdot B$

| A | B | AND_OUT |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

---

### 2. OR Gate (`OR_OUT = A | B`)
- **Logic:** Outputs `1` (HIGH) when **at least one** of the inputs (`A` or `B`) is `1`. Outputs `0` only when both inputs are `0`.
- **Boolean Expression:** $X = A + B$

| A | B | OR_OUT |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

---

### 3. NOT Gate (`NOT_OUT = ~A`)
- **Logic:** Also known as an **inverter**. Outputs the logical complement of input `A` (`1` becomes `0`, and `0` becomes `1`). *(Note: In `module.v`, `NOT_OUT` operates on input `A`.)*
- **Boolean Expression:** $X = \overline{A}$

| A | NOT_OUT |
| :-: | :-: |
| 0 | 1 |
| 1 | 0 |

---

### 4. NAND Gate (`NAND_OUT = ~(A & B)`)
- **Logic:** Equivalent to an **AND gate followed by a NOT gate**. Outputs `0` (LOW) only when both `A` and `B` are `1`; outputs `1` for all other combinations. NAND is a universal gate.
- **Boolean Expression:** $X = \overline{A \cdot B}$

| A | B | NAND_OUT |
| :-: | :-: | :-: |
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

---

### 5. NOR Gate (`NOR_OUT = ~(A | B)`)
- **Logic:** Equivalent to an **OR gate followed by a NOT gate**. Outputs `1` (HIGH) only when **both** inputs `A` and `B` are `0`. Outputs `0` if either input is `1`. NOR is also a universal gate.
- **Boolean Expression:** $X = \overline{A + B}$

| A | B | NOR_OUT |
| :-: | :-: | :-: |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

---

### 6. XOR Gate (`XOR_OUT = A ^ B`)
- **Logic:** **Exclusive OR**. Outputs `1` (HIGH) when the inputs are **different** (one is `1` and the other is `0`), and `0` when both inputs are identical.
- **Boolean Expression:** $X = A \oplus B$

| A | B | XOR_OUT |
| :-: | :-: | :-: |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

---

### 7. XNOR Gate (`XNOR_OUT = ~(A ^ B)`)
- **Logic:** **Exclusive NOR** (equivalence gate). Outputs `1` (HIGH) when both inputs `A` and `B` are **equal** (both `0` or both `1`), and `0` when they differ.
- **Boolean Expression:** $X = \overline{A \oplus B}$

| A | B | XNOR_OUT |
| :-: | :-: | :-: |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

---

### Combined Truth Table

| A | B | AND | OR | NOT (`~A`) | XOR | XNOR | NAND | NOR |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 |

---

## How to Run the Simulation

Make sure [Icarus Verilog](https://steveicarus.github.io/iverilog/) is installed and available in your `PATH`.

1. **Compile the design and testbench:**
   ```powershell
   iverilog -o simulator module.v testbench.v
   ```

2. **Run the simulation:**
   ```powershell
   vvp simulator
   ```

The testbench (`basic_gates_tb` in `testbench.v`) applies all four input combinations (`00`, `01`, `10`, `11`) at 10-time-unit intervals, prints live values with `$monitor`, and terminates via `$finish` at time `40`.

---

## Simulation Output

![Verilog Simulation Output in Terminal](assets/simulation_output.png)
