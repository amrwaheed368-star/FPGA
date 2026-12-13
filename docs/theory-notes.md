# Course notes: digital IC design and FPGA architecture

_These are the original notes that used to live in the repository README, kept here unchanged. The `[cite: n]` markers are references to the page numbers of the NTI course material they came from._

# 🚀 Comprehensive Digital IC Design & FPGA Architecture Portfolio

## 👨‍💻 Engineer Profile
* **Name:** Amr Waheed Mohamed Abdallah
* **Institution:** Helwan University - Communications and Electronics Engineering Dept.
* **Program:** Digital Design Using FPGA (National Telecommunication Institute - NTI)

---

## 📚 Part 1: Theoretical Foundations & Digital IC Design

### 1. The Semiconductor Evolution
* **From Tubes to Silicon:** Early computers like ENIAC used thousands of bulky, fragile, and power-hungry vacuum tubes[cite: 67]. In 1947, the invention of the transistor at Bell Labs replaced tubes with tiny solid-state switches[cite: 67]. By 1958-1959, Jack Kilby and Robert Noyce developed the Integrated Circuit (IC), allowing multiple components to be fabricated simultaneously on a single silicon chip[cite: 67].
* **Moore's Law:** Coined in 1965, it states that the transistor count on an IC roughly doubles every two years[cite: 67]. This scaling drives higher performance and features at a lower cost, transitioning modern chips to nodes like 5nm or 3nm using advanced structures like FinFET or Gate-All-Around (GAA)[cite: 67].

### 2. CMOS Technology
* **Complementary MOS:** CMOS pairs a PMOS pull-up network with an NMOS pull-down network[cite: 67]. 
* **Zero Static Power:** Because exactly one network conducts for any given input, there is no direct path from VDD to GND at rest, leading to near-zero ideal static power dissipation[cite: 67].
* **Power Dissipation Components:**
  * **Static Power:** Caused by subthreshold leakage, gate oxide tunneling, and junction leakage, even when the transistor is "OFF"[cite: 67]. Mitigated by power gating and multi-VT designs[cite: 67].
  * **Dynamic Power:** Consumed during switching. It consists of:
    1. *Switching Power:* Charging/discharging load capacitance ($P = \alpha \cdot C \cdot V^2 \cdot f$)[cite: 67].
    2. *Short-Circuit Power:* Brief current spikes when both PMOS and NMOS are partially ON during a transition[cite: 67].
    3. *Glitching Power:* Unintended spurious transitions caused by unequal path delays[cite: 67].

### 3. Application-Specific ICs (ASIC) vs. FPGA
* **ASIC:** Custom-fabricated for a specific function, offering the highest performance and lowest unit cost at high volumes, but requires massive upfront NRE costs and cannot be altered after fabrication[cite: 67].
* **FPGA:** Pre-fabricated chips with reconfigurable logic (LUTs, Flip-Flops, and routing fabrics). They offer lower upfront costs and faster time-to-market but are generally larger and more power-hungry than ASICs[cite: 67].

---

## 💻 Part 2: RTL Design & Verilog Constructs

### 1. Data Types & Abstractions
* **Nets (e.g., `wire`):** Represent physical hardware connections driven by continuous assignments (`assign`)[cite: 74, 75].
* **Variables (e.g., `reg`):** Represent abstract storage in procedural blocks (`always`, `initial`)[cite: 74, 75]. Note: A `reg` does not always synthesize to a physical flip-flop[cite: 67].
* **Parameters:** `parameter` (can be overridden at instantiation) and `localparam` (fixed within the module, typically used for FSM states)[cite: 67, 74, 75].

### 2. Procedural Blocks & Assignments
* **`initial` Blocks:** Execute exactly once at time 0. Used strictly in testbenches (non-synthesizable)[cite: 67, 74, 75].
* **`always` Blocks:** Execute repeatedly. Used for combinational logic (`always @(*)`) or sequential logic (`always @(posedge clk)`)[cite: 67, 74, 75].
* **Blocking (`=`) vs. Non-Blocking (`<=`):**
  * *Blocking:* Executes immediately in order. Strictly used for combinational logic[cite: 67].
  * *Non-Blocking:* Schedules updates at the end of the time step. Strictly used for sequential, clocked logic[cite: 67]. Mixing them inside clocked blocks causes massive simulation-vs-hardware mismatches[cite: 67].

### 3. Advanced Case Statements
* **`case`:** Standard multiplexer/decoder logic[cite: 67].
* **`casex`:** Treats `x`, `z`, and `?` as "don't care" bits. Generally discouraged as it can hide initialization problems in uninitialized logic[cite: 74, 75].
* **`casez`:** Treats only `z` and `?` as "don't care". Highly useful and safer for writing robust testbenches[cite: 74, 75].

### 4. Functions vs. Tasks
* **Functions:** Must execute in zero simulation time (no `#`, `@`, or `wait`), return exactly one value, and are highly synthesizable for combinational logic reuse[cite: 71, 72, 73].
* **Tasks:** Can consume simulation time, have zero or multiple output arguments, can call other tasks/functions, and are mainly used for testbench stimulus generation[cite: 71, 72, 73].

---

## 🎛️ Part 3: Finite State Machines (FSMs)

### 1. Moore vs. Mealy Architectures
* **Moore Machine:** The output depends *only* on the current state. Outputs change synchronously on clock edges, making them stable, slower to react, and less prone to glitches[cite: 67, 72, 73].
* **Mealy Machine:** The output depends on the current state *and* the current inputs. Outputs can change immediately mid-cycle, making them faster but more susceptible to noise and glitches[cite: 67, 72, 73].

### 2. State Encoding Techniques
* **Binary (Sequential):** Minimal flip-flops ($\log_2(N)$) resulting in smaller area, but requires complex combinational decoding logic making it slower[cite: 72, 73].
* **One-Hot:** Uses $N$ flip-flops where only one bit is '1' per state. Yields very simple, fast next-state logic, ideal for FPGAs[cite: 72, 73].
* **Gray Code:** Only 1 bit changes between adjacent states. Minimizes switching activity, lowering dynamic power and reducing asynchronous glitches[cite: 72, 73].

---

## ⏱️ Part 4: Static Timing Analysis (STA)

* **Definition:** STA formally calculates timing paths without dynamic simulation vectors to ensure a design meets frequency constraints[cite: 87, 88].
* **Path Types:** Analyzes paths from Input-to-Register, Register-to-Register, Register-to-Output, and Input-to-Output[cite: 87, 88].
* **Setup Time ($T_{su}$):** The minimum time data must remain stable *before* the active clock edge to ensure correct sampling[cite: 67, 87].
* **Hold Time ($T_{h}$):** The minimum time data must remain stable *after* the active clock edge to prevent capturing the new wrong value[cite: 67, 87].
* **Recovery & Removal Time:** The setup/hold equivalents for asynchronous control signals (like reset) relative to the clock edge[cite: 67].
* **Unateness:** 
  * *Positive Unate:* Output transition matches input transition direction (e.g., AND/OR gates)[cite: 87, 88].
  * *Negative Unate:* Output transition opposes input transition direction (e.g., NAND/NOR gates)[cite: 87, 88].
  * *Non-Unate:* Output transition depends on other input states (e.g., XOR/XNOR gates)[cite: 87, 88].
* **Slack Equation (Setup):** $Slack = Required\ Time - Arrival\ Time$[cite: 87].

---

## 🔬 Part 5: Daily Laboratory Implementations (July)

### 🔹 Day 1 (11/7): Combinational Logic & Data Paths
* **Parameterized ALU (Arithmetic Logic Unit):** Designed a versatile ALU operating on 8-bit operands (`in_a`, `in_b`), driven by a 3-bit `opcode`[cite: 82]. Implemented 8 core instructions (HLT, SKZ, ADD, AND, XOR, LDA, STO, JMP)[cite: 82]. Included a combinational zero-flag detection mechanism (`a_is_zero`) that flags when operand A is null[cite: 82].
* **Tri-State Data Driver:** Modeled a parameterized 8-bit bus driver using a continuous assignment with a conditional operator (`? :`)[cite: 81]. It outputs data when enabled and shifts to a high-impedance state (`8'bZ`) when disabled to prevent bus contention[cite: 81].
* **Address Multiplexer:** Built a parameterized 5-bit MUX to seamlessly select between instruction addresses (fetch phase) and operand addresses (execution phase) based on a select signal[cite: 80].

### 🔹 Day 2 (12/7): Sequential Logic & FSM Controllers
* **CPU Controller FSM:** Developed a robust multi-phase controller to orchestrate a VeriRISC CPU[cite: 83]. The FSM relies on a 3-bit `opcode`, a 3-bit `phase` counter, and a `zero` flag to handle 8 distinct phases (INST_ADDR, INST_FETCH, INST_LOAD, IDLE, OP_ADDR, OP_FETCH, ALU_OP, STORE)[cite: 83]. It accurately generates 9 synchronized control signals (`sel`, `rd`, `ld_ir`, `halt`, `inc_pc`, `ld_ac`, `ld_pc`, `wr`, `data_e`) across the clock cycles[cite: 83].
* **Generic Registers:** Created a flexible 8-bit synchronous register acting as an accumulator or instruction register[cite: 84]. Utilized an active-high synchronous `rst` and a `load` enable condition to retain or update data using safe non-blocking (`<=`) assignments[cite: 84].
* **Shift Registers & Flip-Flops:** Modeled the propagation of synchronous data across multiple clock cycles using top-level module instantiation of custom D-Flip Flops, alongside designing a parameterized 20-bit serial-in/parallel-out shift register.

### 🔹 Day 3 (13/7): Advanced Case Statements
* **Casex vs. Casez Implementations:** Explored hardware synthesis differences when handling "don't care" conditions in Verilog[cite: 24, 25]. Implemented address decoders using `casez` to safely match `?` and `z` states, while learning to avoid the practical pitfalls of `casex` which can propagate uninitialized `x` states in real hardware testing[cite: 24, 25, 26].

### 🔹 Day 4 (14/7): Counters, Memory Arrays & Functions
* **Bidirectional Single-Port RAM:** Modeled a memory block featuring parameterized 5-bit address (`AWIDTH`) and 8-bit data (`DWIDTH`) widths to share instruction and data storage[cite: 85]. Implemented robust logic ensuring simultaneous operations do not conflict by processing writes in procedural blocks and reads via continuous assignments[cite: 85]. Developed custom `write` and `read` testbench tasks to automate ascending and descending address verification[cite: 32].
* **Generic Synchronous Counters:** Designed a 5-bit synchronous up-counter incorporating active-high `rst`, data `load` override, and an `enab` incrementor[cite: 86]. Refactored the counter logic utilizing Verilog `function` constructs to neatly modularize the incrementing algorithm[cite: 29].
* **Stream Parity Generator:** Built a sequential engine utilizing an 8-bit sliding window to calculate the even parity of a continuous serial data stream in real-time[cite: 34].

### 🔹 Day 5 (15/7): Advanced Generate Blocks
* **Scalable Parity with `generate`:** Optimized the previous day's Stream Parity Generator by entirely replacing manual register instantiations with a `genvar` and `generate` loop[cite: 37]. This allowed the design to be instantly scalable to any bus width by dynamically synthesizing a continuous chain of D-Flip Flops during elaboration[cite: 37].

### 🔹 Day 6 (16/7): 2-Segment Finite State Machines
* **FSM Architectural Styles:** Restructured a standard 3-state FSM (Idle, One, Two) using the robust 2-Segment coding style[cite: 39]. This architecture completely separates the sequential state-holding logic (Segment 1) from the combinational next-state and output calculation logic (Segment 2), perfectly eliminating unintended latches and improving synthesis timing[cite: 39].

### 🔹 Day 7 (19/7): Modeling Abstractions & Sequence Detectors
* **Verilog Modeling Styles:** Implemented the exact same 2-bit Up/Down Counter using three vastly different paradigms to deeply understand synthesis trade-offs[cite: 64]:
  1. *Behavioral:* Using high-level `always` blocks and ternary operators[cite: 42].
  2. *Gate-Level:* Deriving minimal Boolean logic equations (XOR, AND, OR) by hand[cite: 43].
  3. *Structural:* Instantiating custom D-Flip Flop modules hierarchically[cite: 44].
* **Switch Debouncer:** Engineered an FSM-based digital filter utilizing a 10-tick counter (`tick_counter`) across 8 states to accurately eliminate mechanical contact bounce in physical switches[cite: 45].
* **Mealy vs. Moore Edge Detectors:** Designed two rising-edge detectors to contrast FSM architectures. The *Mealy* machine reacts instantly using both the current state and input, while the *Moore* machine deliberately delays the output to sync tightly with the next clock edge[cite: 47, 48].
* **Sequence Detectors (110101):** Designed specialized FSMs to detect a 6-bit serial pattern, implementing both *Overlapping* (reusing final bits for the next sequence) and *Non-Overlapping* logical variations[cite: 50].

### 🔹 Day 8 (22/7): Timing Paths & Synchronization
* **Static Timing Analysis Fundamentals:** Designed a module explicitly routing data through synchronous (registered) flip-flop stages versus direct asynchronous combinational paths, establishing practical, code-level groundwork for setup and hold time analysis[cite: 52].

### 🔹 Integrated Pipeline Project
* **RAM → PISO → SIPO → ALU Data Path:** Integrated multiple previously built components into a seamless streaming data path pipeline[cite: 78]. 20-bit test vectors are fetched from the RAM, serialized bit-by-bit via a Parallel-In Serial-Out (PISO) shift register, and transmitted with a `valid` handshake signal[cite: 78]. A Serial-In Parallel-Out (SIPO) register reassembles the bits conditionally based on the `valid` flag[cite: 78]. Finally, the reassembled 20-bit parallel word is sliced into `alu_en`, `opcode`, `in_a`, and `in_b` to directly drive the parameterized ALU[cite: 78].

---

## 🏎️ Capstone Project: Advanced Automotive ECU

### Objective
This capstone project applies digital logic to modern vehicle engineering. It integrates four distinct vehicle subsystems into a single, non-blocking FPGA architecture to manage safety, fuel economy, and real-time performance tuning[cite: 57, 65].

### Subsystems Implemented

1. **Active Spoiler System (Aerodynamics)** 🪽
   * Continuously monitors vehicle speed and brake pedal status to adjust the rear spoiler via a generated PWM signal (`spoiler_pwm`)[cite: 54, 57].
   * Transitions between angles: `CLOSED` (Speed < 80), `CRUISE` (Speed > 80), `TRACK` (Speed > 150), and `AIRBRAKE` (Max angle when braking above city speeds)[cite: 54, 57].
   * Includes a sequential smoothing timer to model realistic mechanical actuator deployment without sudden jerks[cite: 54].

2. **Advanced Parking System (Proximity)** 🅿️
   * Analyzes an ultrasonic `echo_pulse` width to determine obstacle distance, categorizing it into predefined thresholds (`ZONE_MID`, `ZONE_CLOSE`, `ZONE_DANGER`)[cite: 55, 57].
   * Drives visual indicators (`led_green`, `led_yellow`, `led_red`) and modulates a `buzzer_out` frequency that toggles faster as the obstacle approaches[cite: 55].

3. **Drive Mode Controller (Performance)** ⚙️
   * Dynamically remaps throttle inputs to an electric motor's PWM duty cycle based on the active mode (`Eco`, `Normal`, `Sport`, `Track`)[cite: 56, 57].
   * Features a hardware rate-limiter (`smooth_timer`) that protects the 200V DC motor from violent current spikes during aggressive throttle changes[cite: 56, 65].

4. **Smart RPM Limiter (Engine Protection)** 🛑
   * Implements real-time hardware comparators against engine RPM thresholds[cite: 58, 65].
   * **Soft Cut (9,000 RPM):** Triggers a `spark_retard` warning signal[cite: 58].
   * **Hard Cut (10,000 RPM):** Immediately drops a `fuel_cut` signal to halt acceleration[cite: 58].
   * **Launch Control:** Detects when the vehicle is stationary (Speed=0), brakes are applied, and throttle is full, holding the RPM precisely at 4,000 via a controlled spark retard[cite: 58].

5. **Traction and ABS System (Safety)** 🛞
   * Compares `front_wheel_speed` and `rear_wheel_speed` to calculate mechanical slip[cite: 57, 63].
   * **ABS (Anti-lock Braking):** If braking is active and slip exceeds `MAX_SLIP` (15), it forces the motor PWM to 0 and rapidly pulses the `abs_brake_pulse` signal[cite: 63].
   * **TCS (Traction Control):** If accelerating and the rear wheels lose grip, it forcefully bit-shifts (`>> 1`) the motor's PWM input, instantly halving engine torque until traction is restored[cite: 63].

### Verification
Every subsystem is paired with an exhaustive Verilog Testbench (`tb_*.v`) injecting realistic edge cases—such as sudden traction loss, varied echo pulse widths, and shifting drive modes under heavy throttle—verified successfully in simulation[cite: 59, 60, 61, 62, 63, 65].

---
## 🛠️ Tools & Technologies
* **Language:** Verilog HDL
* **Skills:** RTL Architectural Design, Finite State Machines (FSMs), Static Timing Analysis (STA), Sequential vs. Combinational Integration, Hardware Emulation, PWM Signal Generation.
