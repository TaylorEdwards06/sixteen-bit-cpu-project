# Project PSI

Project PSI is a guided build of a five-stage 16-bit CPU and its verification
environment. It preserves the original ISA for valid programs and keeps the
single-cycle reference project in [project_old_school](../project_old_school/README.md).

## Current exercise

**Exercise 1: pipeline-register control.**

- Implement [rtl/pipeline_register.sv](rtl/pipeline_register.sv).
- Check it with [tests/tb_pipeline_register.sv](tests/tb_pipeline_register.sv).
- Use [tests/run_pipeline_register.do](tests/run_pipeline_register.do) to run
  the exercise in ModelSim or Questa.

The module body is a TODO for the user. Its behavioral test is expected to
fail until the storage and control logic are implemented. Later modules and
verification exercises will be prepared after this exercise is reviewed.

The detailed local workbook is `docs/private/pipeline_workbook.md`. That
folder stays ignored by Git.

## Run the exercise

From the repository root, enter this project and run ModelSim:

```sh
cd project_psi
vsim -c -do tests/run_pipeline_register.do
```

In the ModelSim GUI, from the repository root, use:

```tcl
do project_psi/tests/run_pipeline_register.do
```

The script resolves the project path from its own location. It compiles only
this exercise, checks the testbench's completion flag, and exits with a
nonzero code for an incomplete or failing run. It exits ModelSim when done;
use a separate simulator session if you are inspecting another design.

## Agreed architecture

| Area | Contract |
|---|---|
| Stages | IF, ID, EX, MEM, WB |
| ISA | Existing instruction encodings, registers, and valid-program semantics |
| Memory | Separate instruction/data interfaces; one-cycle synchronous reads, clocked data writes, one CPU clock |
| Dependencies | Forwarding, automatic stalls, and WB-to-ID bypass |
| Branches | Resolve in EX; continue sequential fetch and flush younger work when taken |
| Flags | Commit Z/N/C/V in WB; forward pending older flags to EX branches |
| HALT | Stop fetch in EX, discard younger work, drain older instructions, assert halted at WB |
| Faults | Stop on illegal instructions or misaligned loads/stores; save cause and faulting instruction PC until reset |
| Reset | Synchronous, active-high; memory arrays are not cleared by CPU reset |

The new fault policy intentionally differs from the original core's
status-and-continue behavior. A software trap handler is a later feature.

The phase ends with a verified portable core ready for FPGA integration.
Cyclone V is a tentative target; board selection, synthesis configuration,
pin assignments, timing constraints, and hardware testing come later.

## Learning and ownership

The user implements the CPU logic and wiring, scoreboard, constraints,
coverage exercises, Python expected-trace exporter, program loader, and
completion/memory-write monitors. Codex supplies interfaces, TODO skeletons,
directed exercise checks, fixtures, run scripts, explanations, and reviews.

Small standalone [verification labs](verification_labs/README.md) will lead
into instruction-by-instruction comparison with Python reference results.
Each exercise is prepared and reviewed before the next begins.

See [the roadmap](docs/roadmap.md) for the overall sequence.
