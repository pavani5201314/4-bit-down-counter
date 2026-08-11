# 4-Bit Down Counter in Verilog

## 📌 Project Description

This project implements a **4-bit synchronous down counter** using Verilog HDL.

The counter starts from `1111` (decimal 15) when reset is active and decreases by one on every positive edge of the clock.

### Counter Sequence

```text
15 → 14 → 13 → 12 → 11 → 10 → 9 → 8
→ 7 → 6 → 5 → 4 → 3 → 2 → 1 → 0
→ 15 → 14 → ...
```

## 🛠️ Technologies Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## 📁 Project Files

```text
4-bit-down-counter/
│
├── down_counter_4bit.v
├── tb_down_counter_4bit.v
└── README.md
```

## 🔌 Inputs and Outputs

| Signal  | Direction |  Width | Description           |
| ------- | --------- | -----: | --------------------- |
| `clk`   | Input     |  1 bit | Clock signal          |
| `reset` | Input     |  1 bit | Resets counter to 15  |
| `count` | Output    | 4 bits | Current counter value |

## ⚙️ Working Principle

The counter operates on every positive edge of the clock.

When `reset = 1`:

```text
count = 1111
```

When `reset = 0`:

```text
count = count - 1
```

Since the counter is 4 bits wide, after reaching zero it wraps around:

```text
0000 → 1111
```

## 💻 Simulation Using Icarus Verilog

Install Icarus Verilog and run:

```bash
iverilog -o counter_sim down_counter_4bit.v tb_down_counter_4bit.v
vvp counter_sim
```

The terminal displays the counter values during simulation.

## 📊 Expected Output

```text
Time    Reset   Count
0       1       1111 (15)
10      0       1110 (14)
20      0       1101 (13)
30      0       1100 (12)
40      0       1011 (11)
50      0       1010 (10)
60      0       1001 (9)
70      0       1000 (8)
80      0       0111 (7)
90      0       0110 (6)
100     0       0101 (5)
110     0       0100 (4)
120     0       0011 (3)
130     0       0010 (2)
140     0       0001 (1)
150     0       0000 (0)
160     0       1111 (15)
170     0       1110 (14)
```

## 📈 Waveform

The waveform can be viewed using GTKWave if a VCD file is generated.

Add this to the testbench:

```verilog
$dumpfile("down_counter.vcd");
$dumpvars(0, tb_down_counter_4bit);
```

Then run:

```bash
iverilog -o counter_sim down_counter_4bit.v tb_down_counter_4bit.v
vvp counter_sim
gtkwave down_counter.vcd
```

The waveform will show `clk`, `reset`, and `count`.

## 🎯 Applications

4-bit counters are commonly used in:

* Digital electronics
* Frequency division
* Timers
* Digital clocks
* Sequential logic
* FPGA projects
* Control systems

## 👨‍💻 Author

**Your Name**

GitHub: `https://github.com/YourUsername`

## 📜 License

This project is available for educational purposes.
