# PSI Roadmap

Prepare one exercise at a time. Each exercise has a behavioral contract,
user-owned implementation, runnable checks, and a review before moving on.
The groups below describe the direction; they do not contain future module
solutions or require all their files to exist yet.

## 1. Pipeline-register control — current

Implement a parameterized register that carries a payload and a valid bit.
Learn how reset, flush, enabled capture, holds, and bubbles differ. The first
testbench checks control priorities, synchronous behavior, and two widths.

## 2. Standalone verification practice

Implement a scoreboard against synthetic expected and observed event streams.
Detect wrong, missing, and extra events and report useful mismatch details.
Practice classes, queues, constraints, reproducible seeds, and coverage in
small exercises before attaching these pieces to the CPU.

The existing constrained-random ALU test in the old project is a working
reference for the user's ModelSim installation. Check native covergroup
support when that lesson is reached; manual counters provide a baseline.

## 3. Clocked memory and reference inputs

Build synchronous memory and fetch behavior in separate exercises. An
enabled read samples its address at a rising edge and updates its result
after that edge; a disabled read holds its output. Keep instruction data
aligned with the matching PC and valid bit.

Implement the Python expected-trace exporter and program/data image loader.
The generated images feed both the reference model and RTL. Reuse copies of
existing implemented components as needed, keeping PSI resources in this
project and leaving the original project independent.

## 4. Datapath and scoreboard integration

Build IF/ID/EX/MEM/WB incrementally and connect short directed programs to
the user-written completion monitor and scoreboard. Compare successful
instruction effects in program order, with separate terminal fault events.

Monitor real data-memory writes as well as completion metadata. A store
writes memory in MEM before reaching WB, so queue actual write transactions
and match them when the corresponding store completes. Comparing live whole
memory after each completed instruction would observe younger stores early.

## 5. Hazards, branches, and completion

Add forwarding and automatic stalls, including ALU operands, address bases,
store data, load-use dependencies, and WB-to-ID bypass. Commit flags in WB
and forward the newest older flags to branches in EX.

Resolve branches and jumps in EX and invalidate younger instructions and
wrong-path fetch responses when taken. Add HALT drain and fault-stop behavior
in small exercises, including concurrent faults, redirects, and HALT.

Carry illegal-instruction status to MEM and check memory alignment there.
An authoritative MEM fault cancels younger work while preserving the older
WB instruction's completion. Save fault cause and instruction PC until reset.

## 6. Constrained random testing and coverage

Extend the labs into legal instruction/program generation. Begin with
bounded straight-line programs and safe aligned memory operations, then add
controlled dependencies and bounded branches. Use separate modes for legal
programs and intentional faults.

Cover opcodes, immediate boundaries, dependency distances, both ALU operands,
address/store forwarding, stalls, flag-to-branch dependencies, taken and
untaken branches, wrong-path suppression, HALT, and fault ordering.

Save the seed, images, simulator version, expected events, and actual events.
A regression passes when all events match, the expected terminal event
occurs, no extra events or unmatched writes remain, and the watchdog does
not expire. Use coverage gaps to guide further tests.

## Later FPGA integration

Select the final board, device part, and toolchain. Cyclone V remains
tentative. Board-specific memory initialization, synthesis, clock/reset
wrapping, pins, timing constraints, and physical testing follow the verified
portable pipeline phase.
