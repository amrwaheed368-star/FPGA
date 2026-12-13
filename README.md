# FPGA Digital Design Portfolio

RTL work in Verilog and SystemVerilog from the **Digital Design Using FPGA**
program at the National Telecommunication Institute (NTI), plus the final
project: a set of automotive control blocks running on an FPGA.

**Author:** Amr Waheed Mohamed Abdallah
**Institution:** Helwan University, Communications and Electronics Engineering
**Program:** Digital Design Using FPGA, National Telecommunication Institute (NTI), 2026

## What is in this repository

One folder per lab session (`NTI_11_7` through `NTI_22_7`), each holding the
design files written in that session and a self-checking testbench, and one
folder for the final project. The designs are plain synthesizable RTL, small
enough to read in one sitting, and every testbench prints `PASS` or `FAIL` per
vector so a run tells you whether the logic still works.

The labs follow the course: combinational blocks and registers, a small CPU
controller, `casex`/`casez`, counters and inferred memory, FSM styles, edge
detectors and debouncers, and finally timing paths with an XDC constraints
file. The project folder puts five automotive subsystems (ABS, traction
control, RPM limiter, active spoiler, parking assist) together on one FPGA.

The written course notes that used to be the README are kept in
`docs/theory-notes.md`.

Everything here simulates in Icarus Verilog. The `.zip` files are the original
Xilinx Vivado project archives, and `NTI_22_7/timing_paths.xdc` is the Vivado
constraints file for the timing lab.

## Quick start

```sh
git clone https://github.com/amrwaheed368-star/FPGA.git
cd FPGA

# one lab, one command: design file + its testbench
iverilog -g2012 -o tb_alu NTI_11_7/my_custom_alu.v NTI_11_7/tb_my_custom_alu.v
vvp tb_alu
```

The `-g2012` flag matters for the two `.sv` files; it is harmless for the
`.v` files, so it is simplest to always pass it.

## Folder by folder

| Folder | Topic | Design files | Testbenches |
| --- | --- | --- | --- |
| `NTI_11_7` | Combinational blocks and registers | `my_custom_alu.v`, `my_custom_driver.v`, `my_custom_mux.v`, `my_custom_reg.v` | four, one per design |
| `NTI_12_7` | CPU controller, shift register, flip-flop | `my_custom_controller.v`, `my_custom_shiftreg.v`, `top_custom_dff.v` | `tb_my_custom_controller.v`, `tb_my_custom_reg_2.v` |
| `NTI_13_7` | `casex` versus `casez` | `my_casex_module.v`, `my_casez_module.v` | `tb_casexz_modules.v` |
| `NTI_14_7` | Counters, parity, inferred RAM | `my_counter_beh.v`, `my_counter_func.v`, `my_parity_gen.v`, `memory.sv` | `tb_my_counter.v`, `tb_my_parity.v`, `tb_my_memory.v` |
| `NTI_15_7` | Generic parity, one-bit register | `my_gen_parity.v`, `my_simple_reg.v` | `tb_my_custom_mem.v` |
| `NTI_16_7` | FSM styles and encoding | `my_custom_fsm.v`, `fsm_red.sv`, `fsm_multi.sv` | `tb_my_custom_fsm.v` |
| `NTI_19_7` | Edge detectors, debouncer, sequence detectors | `my_debouncer.v`, `my_edge_mealy.v`, `my_edge_moore.v`, `my_seq_det_non.v`, `my_seq_det_over.v`, `my_updown_beh.v`, `my_updown_gate.v`, `my_updown_struct.v` | `tb_my_debouncer.v`, `tb_my_edge.v` |
| `NTI_22_7` | Timing paths and constraints | `my_timing_paths.v`, `timing_paths.xdc` | none (static timing lab) |
| `fpga-project` | Automotive ECU on FPGA | `Active_Spoiler_System.v`, `Advanced_Parking_System.v`, `Drive_Mode_Controller.v`, `Smart_RPM_Limiter.v`, `Traction_ABS_System.v`, `top_mod_ECU.v` | five, one per subsystem |

Each lab folder also contains the Vivado project archive (`NTI_*_7.zip`), and
`NTI_11_7/transcript` is the saved tool log from that session.

## Module notes

### NTI_11_7 - combinational building blocks and registers

- `my_custom_alu` (`W = 8`): arithmetic unit with a registered output, reset
  and load.
- `my_custom_driver` (`W = 8`): enabled bus driver; drives `val_in` onto
  `val_out` when `enable` is high.
- `my_custom_mux` (`W = 6`): 2:1 multiplexer selected by `s_line`.
- `my_custom_reg` (`W = 8`): register with `rst` and `load`.

### NTI_12_7 - controller, shift register, flip-flop

- `my_custom_controller`: decodes a 3-bit opcode with a 3-bit phase counter and
  produces the control signals of a small CPU (`alu_res`, `mux_sel`, `mem_rd`,
  `ld_inst_reg`, `pc_inc`, `sys_halt`, `pc_ld`, `bus_en`). The testbench walks
  through the JMP phases 0 to 7.
- `my_custom_shiftreg` (`W = 20`): serial-in, parallel-out shift register with
  a shift enable.
- `top_custom_dff`: single D flip-flop with asynchronous reset (module
  `my_custom_dff`).
- `tb_my_custom_reg_2` instantiates `my_custom_reg` from `NTI_11_7`, so compile
  that file alongside it.

### NTI_13_7 - casex versus casez

`my_casex_module` and `my_casez_module` implement the same 4:1 selector twice,
once with `casex` and once with `casez`, to show the difference in how `x` and
`z` are treated as don't-care. `tb_casexz_modules` sweeps `sel` from 0 to 7 and
prints both outputs side by side.

### NTI_14_7 - counters, parity, inferred memory

- `my_counter_beh` (`W = 5`): behavioural up counter with load and enable.
- `my_counter_func` (`W = 5`): the same counter built around a function.
- `my_parity_gen`: parity generator.
- `memory.sv` (`AWIDTH = 5`, `DWIDTH = 8`): inferred RAM with a bidirectional
  `data` bus, write and read strobes.

### NTI_15_7 - generic parity and a one-bit register

`my_gen_parity` (`WIDTH_P`) accumulates parity on a serial input.
`my_simple_reg` is a single-bit register. `tb_my_custom_mem` targets the
`memory` module from `NTI_14_7`.

### NTI_16_7 - FSM styles

`my_custom_fsm` is the lab machine and passes its testbench. `fsm_red.sv` and
`fsm_multi.sv` are two encodings of the same machine (both declare module
`fsm_2`), so compile one at a time.

### NTI_19_7 - edge detection, debouncing, sequence detection

`my_edge_mealy` and `my_edge_moore` are the same edge detector in both styles.
`my_debouncer` filters a mechanical switch. `my_seq_det_non` and
`my_seq_det_over` detect a bit sequence without and with overlap.
`my_updown_beh`, `my_updown_gate` and `my_updown_struct` are one up/down
counter written behaviourally, from gates, and structurally.

### NTI_22_7 - timing paths

`my_timing_paths` takes a synchronous and an asynchronous input and shows how
they behave on the same clock. `timing_paths.xdc` holds the Vivado constraints
used in that lab. There is no testbench; the lab is about static timing
analysis, so it is run through synthesis and timing report rather than
simulation.

### fpga-project - automotive ECU on FPGA

Five subsystems and a top level that ties them together:

- `Traction_ABS_System` - ABS and traction control.
- `Smart_RPM_Limiter` - RPM limit with hysteresis.
- `Active_Spoiler_System` - deploys the spoiler from speed and drive mode.
- `Advanced_Parking_System` - ultrasonic distance measurement and warning.
- `Drive_Mode_Controller` - selects the drive mode.
- `top_mod_ECU` - top level for the board.

`Ecu NTI Project_merged.pdf` is the project report. Each subsystem has its own
testbench. A standalone copy of this work is also published as
`automotive-ecu-fpga-main`.

## Simulating

Requirements: Icarus Verilog 10 or newer (`iverilog` and `vvp`). Install it
with `sudo apt install iverilog` on Debian or Ubuntu, `brew install icarus-verilog`
on macOS, or from bleyer.org/icarus on Windows.

Run a single testbench:

```sh
iverilog -g2012 -o tb_out NTI_14_7/my_counter_beh.v NTI_14_7/my_counter_func.v \
    NTI_14_7/tb_my_counter.v
vvp tb_out
```

Run the whole final project (all subsystems plus their testbenches):

```sh
iverilog -g2012 -o tb_ecu fpga-project/*.v
vvp tb_ecu
```

Run every lab testbench in one go:

```sh
for tb in */*tb*.v; do
  dir=$(dirname "$tb")
  name=$(basename "$tb" .v)
  srcs=$(ls "$dir"/*.v "$dir"/*.sv 2>/dev/null)
  iverilog -g2012 -o "/tmp/$name" $srcs 2>/dev/null &&
    echo "== $name" && vvp "/tmp/$name" | tail -3
done
```

That loop compiles each folder as a whole, so it skips the folders that need a
hand-picked file list: `NTI_12_7` (one testbench needs `my_custom_reg` from
`NTI_11_7`), `NTI_14_7` and `NTI_15_7` (the memory module, see Known issues),
and `NTI_16_7` (two files declare module `fsm_2`). Use the single-testbench
command above with an explicit file list for those.

### Vivado

The `.zip` files are Vivado project archives: in Vivado use
**File > Project > Open Archive**, or create a project and add the folder's
sources by hand. For the timing lab, add `NTI_22_7/timing_paths.xdc` as the
constraints file and run Synthesis and Report Timing Summary. Vivado is not
needed for any of the simulation above.

## What was actually run

Every testbench was compiled and run with Icarus Verilog 11.0. Results:

| Testbench | Files it needs | Result |
| --- | --- | --- |
| `NTI_11_7/tb_my_custom_alu.v` | `my_custom_alu.v` | pass, "All Register tests passed" |
| `NTI_11_7/tb_my_custom_driver.v` | `my_custom_driver.v` | pass |
| `NTI_11_7/tb_my_custom_mux.v` | `my_custom_mux.v` | pass |
| `NTI_11_7/tb_my_custom_reg.v` | `my_custom_reg.v` | pass |
| `NTI_12_7/tb_my_custom_controller.v` | `my_custom_controller.v` | pass, "All tests completed" |
| `NTI_12_7/tb_my_custom_reg_2.v` | `NTI_11_7/my_custom_reg.v` | pass |
| `NTI_13_7/tb_casexz_modules.v` | both case modules | pass, output table printed |
| `NTI_14_7/tb_my_counter.v` | both counter files | pass, "All Counter tests passed" |
| `NTI_14_7/tb_my_parity.v` | `my_parity_gen.v` | pass, "All Parity tests passed" |
| `NTI_14_7/tb_my_memory.v` | `memory.sv` | does not elaborate, see Known issues |
| `NTI_15_7/tb_my_custom_mem.v` | `NTI_14_7/memory.sv` | does not elaborate, same cause |
| `NTI_16_7/tb_my_custom_fsm.v` | `my_custom_fsm.v` | pass, "All FSM tests passed" |
| `NTI_19_7/tb_my_debouncer.v` | `my_debouncer.v` | pass |
| `NTI_19_7/tb_my_edge.v` | both edge detectors | pass, "Edge Detector Tests Finished" |
| `fpga-project/tb_Active_Spoiler_System.v` | project files | pass |
| `fpga-project/tb_Drive_Mode_Controller.v` | project files | pass |
| `fpga-project/tb_Smart_RPM_Limiter.v` | project files | pass |
| `fpga-project/tb_Traction_ABS_System.v` | project files | pass |
| `fpga-project/tb_parking_system.v` | project files | pass |

## Known issues

1. `NTI_14_7/memory.sv` declares its clock port as `cl` but uses `clk` in the
   body, so it does not elaborate in Icarus Verilog (or any other tool) and
   `tb_my_memory` / `tb_my_custom_mem` cannot run. The fix is one word:
   `input wire clk`. It is left as committed so the lab files stay as they were
   submitted.
2. `NTI_16_7/fsm_red.sv` and `NTI_16_7/fsm_multi.sv` both declare module
   `fsm_2`. They are alternatives, not a pair; compile one at a time.
3. The `.zip` files are binary Vivado archives. They are not needed for
   simulation and `git diff` will not show their contents.

## License

MIT, see `LICENSE`. Copyright (c) 2026 Amr Waheed Mohamed Abdallah.
