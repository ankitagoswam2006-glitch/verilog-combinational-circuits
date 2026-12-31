# Verilog HDL: Design and Verification of Combinational Circuits

This repository contains all three mini-projects listed in the Digital Design using Verilog HDL assignment.

## Projects
1. **16x1 Multiplexer using 2x1 MUX** — behavioral 2x1 building block connected hierarchically to form a 16x1 mux.
2. **3:8 Decoder with Enable** — behavioral decoder using a `case` statement and active-high enable.
3. **4-bit ALU** — eight operations selected using a `case` statement.

## Repository structure
```text
Verilog_Combinational_Circuits/
├── Project1_16x1_Multiplexer/
│   ├── mux16x1.v
│   └── tb_mux16x1.v
├── Project2_3x8_Decoder/
│   ├── decoder3x8.v
│   └── tb_decoder3x8.v
├── Project3_4bit_ALU/
│   ├── alu4bit.v
│   └── tb_alu4bit.v
├── README.md
└── PROJECT_REPORT.md
```

## ALU operation table
| `op` | Operation | Description |
|---|---|---|
| 000 | Addition | `a + b` |
| 001 | Subtraction | `a - b` |
| 010 | AND | `a & b` |
| 011 | OR | `a \| b` |
| 100 | XOR | `a ^ b` |
| 101 | NOT | `~a` |
| 110 | Left shift | `a << b[1:0]` |
| 111 | Right shift | `a >> b[1:0]` |

The ALU result is 5 bits wide. Addition preserves carry-out. Subtraction is represented as a 5-bit unsigned two's-complement result. Shift amount is taken from the two least significant bits of `b`.

## Run with Icarus Verilog
Install Icarus Verilog, then run each project from the repository root:

```bash
iverilog -g2012 -o mux_sim Project1_16x1_Multiplexer/mux16x1.v Project1_16x1_Multiplexer/tb_mux16x1.v
vvp mux_sim

iverilog -g2012 -o decoder_sim Project2_3x8_Decoder/decoder3x8.v Project2_3x8_Decoder/tb_decoder3x8.v
vvp decoder_sim

iverilog -g2012 -o alu_sim Project3_4bit_ALU/alu4bit.v Project3_4bit_ALU/tb_alu4bit.v
vvp alu_sim
```

## Verification coverage
- MUX testbench checks every select value for five input patterns (80 checks).
- Decoder testbench checks all eight addresses with enable low and all eight addresses with enable high (16 checks).
- ALU testbench checks all 16 × 16 operand pairs for each of the eight operations (2048 checks).

Capture your own simulator console output and waveform screenshots for submission. The testbenches do not automatically create waveform files; add `$dumpfile`/`$dumpvars` or use your simulator's waveform interface if required.
