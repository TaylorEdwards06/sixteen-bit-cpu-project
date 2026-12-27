# Sixteen-bit CPU Projects

Two educational CPU projects share this repository and instruction set.

| Project | Purpose | Status |
|---|---|---|
| [project_old_school](project_old_school/README.md) | Original single-cycle CPU, Python emulator, and tests | Implemented |
| [project_psi](project_psi/README.md) | Five-stage CPU and guided verification exercises | Pipeline-register exercise prepared |

The original project's source files, tests, emulator, and documentation now
live under `project_old_school/`. Run its existing commands from that folder.
New pipeline and verification resources live under `project_psi/`.

The PSI project follows a guided build: the user implements the RTL and
verification logic, with interfaces, exercise checks, scripts, and teaching
notes supplied incrementally. See the [PSI roadmap](project_psi/docs/roadmap.md).

## Run the existing emulator tests

From the repository root:

```sh
cd project_old_school
PYTHONDONTWRITEBYTECODE=1 python3 tests/test_emulator.py
PYTHONDONTWRITEBYTECODE=1 python3 tests/test_emulator_extended.py
PYTHONDONTWRITEBYTECODE=1 python3 tests/test_memory_access.py
```

The existing ModelSim/Questa regression remains available from that folder:

```sh
./tests/run_all_rtl_tests.sh
```

## Start the PSI project

Read [the PSI project overview](project_psi/README.md), then implement
`project_psi/rtl/pipeline_register.sv` and run its exercise testbench.

Local learning workbooks under either project's `docs/private/` folder are
ignored by Git.
