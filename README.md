# Verilog Labs - UPT Digital Logic & Computer Architecture

Hardware description language projects developed during **Computer Architecture** and **Digital Logic Design** courses at **Politehnica University of Timișoara** (UPT).

## 📁 Repository Structure

```
verilog-labs-upt/
├── logica-digitala/          # Digital Logic Design course
│   ├── Combinational circuits (7-seg decoder, multiplexers, adders)
│   ├── Sequential circuits (counters, FSMs)
│   └── Comprehensive testbenches
│
└── arhitectura-calculatoarelor/   # Computer Architecture course
    ├── LFSR/SISR verification modules
    ├── Register file (4x8)
    ├── FSM implementations
    └── Producer-consumer architecture
```

---

## 🔌 Digital Logic Design (logica-digitala/)

Implementation of fundamental digital components with comprehensive test benches:

### Combinational Logic
- **seven_seg_decoder.v** - BCD to 7-segment display decoder
- **fac.v + rca.v** - Full adder cell & 4-bit Ripple Carry Adder
- **mux2_1.v + mux_tree.v** - 2-to-1 multiplexer and tree-based 8-to-1 MUX

### Sequential Logic  
- **counter.v** - Synchronous counter (counts 0-10 with reset)
- **moore.v** - Moore state machine (sequence detector)

### Complete testbench coverage
All modules include corresponding `*_tb.v` testbenches for verification.

---

## 🖥️ Computer Architecture (arhitectura-calculatoarelor/)

### LFSR/SISR for Test Automation
- **lfs5rb.v** - 5-bit Linear Feedback Shift Register with generate loop
- **sisr4b.v** - 4-bit Signature Register for BIST (Built-In Self-Test)
- **d_ff.v** - D flip-flop with asynchronous set/reset

### Register File
- **regfl4x8.v** - 4x8 register file with dual-port access
- **decoder2to4.v** - 2-to-4 decoder with enable
- **reg8.v** - 8-bit register with load enable
- **mux2s.v / mux_2s.v** - Multiplexers for read port selection

### Finite State Machines
- **coffee_machine.v** - Vending machine FSM (credit-based selection)
- **cons.v + prod.v** - Producer-consumer architecture for sequential data validation

### Utility Modules
- **check.v** - Combinational logic checker
- **counter_param.v** - Parametrized counter with configurable width

---

## 🛠️ Tools & Methodology

- **HDL:** Verilog
- **Simulation:** ModelSim/VSIM
- **Verification:** Test bench driven development
- **Target Board:** Quartus/FPGA UPT development board

---

## 🚀 How to Run Simulations

### Compile and simulate a module:
```bash
# Navigate to directory
cd logica-digitala/

# Compile module + testbench
vlog moore.v moore_tb.v

# Run simulation (command-line)
vsim -c moore_tb -do "run -all; quit"

# OR run with GUI for waveform analysis
vsim moore_tb
# In ModelSim GUI: run -all
```

### For multi-file projects (e.g., register file):
```bash
cd arhitectura-calculatoarelor/

# Compile all dependencies
vlog d_ff.v decoder2to4.v reg8.v mux2s.v
vlog regfl4x8.v regfl4x8_tb.v

# Simulate
vsim -c regfl4x8_tb -do "run -all; quit"
```

---

## 📝 Learning Outcomes

Through these projects, I gained hands-on experience with:

✅ Verilog syntax and HDL best practices  
✅ Sequential vs. combinational logic design  
✅ State machine implementation (Moore/Mealy)  
✅ Test bench creation and waveform analysis  
✅ Hardware verification methodologies (LFSR/SISR for BIST)  
✅ Modular design and hierarchical instantiation  
✅ Parametrized modules and generate loops  

---

## 📌 Course Information

**University:** Politehnica University of Timișoara (UPT)  
**Program:** Computer Science, Year 2  
**Courses:**  
- Digital Logic Design  
- Computer Architecture  

**Academic Years:** 2023-2024, 2024-2025

---

## 🔍 Key Highlights for Embedded Systems

These projects demonstrate foundational skills for **embedded systems and FPGA development**:

- **LFSR/SISR modules** → Used in test pattern generation and signature analysis (essential for hardware testing)
- **Register file design** → Understanding of memory hierarchies and data storage
- **FSM implementations** → State-based control logic (used in protocols, controllers)
- **Producer-consumer architecture** → Data validation patterns (similar to sensor processing, communication buffers)

---

## 📧 Contact

**Stefan Andrei Sirbu**  
📧 stefan.andrei.sirbu@gmail.com  
🎓 Computer Science @ UPT  
🔗 GitHub: [st3fansrb](https://github.com/st3fansrb)
