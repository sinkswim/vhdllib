# vhdllib

A personal collection of VHDL components and small processor-building blocks.
The modules range from elementary logic gates and flip-flops to arithmetic units,
memories, finite-state machines, and control units.

This is a learning and reference collection rather than a single packaged library.
Most modules are standalone entities, while a few depend on package files or other
components in the same directory.

## Repository layout

| Directory | Contents |
| --- | --- |
| [`basic/`](basic/) | Logic gates, multiplexers, comparators, drivers, incrementers, and up/down counters. |
| [`math/`](math/) | Adders, ripple/ carry-select adders, carry generation, accumulator, ALU, Pentium 4-style adder and sum-generator components, and a Booth multiplier. |
| [`storage/`](storage/) | Flip-flops, generic registers, register banks and register files, shift registers, and a windowed register file. |
| [`mem/`](mem/) | A RAM and a ROM example. |
| [`fsm/`](fsm/) | Three-cycle and variable-cycle high-level FSM examples. |
| [`control units/`](control%20units/) | FSM, hardwired, and microprogrammed control-unit implementations for MIPS-like processors. |
| [`free range/`](free%20range/) | Examples and RTL exercises based on the *Free Range VHDL* book. |

## Notable components

- `basic/comparator.vhd` and `basic/magn_comp.vhd` - behavioral and structural magnitude comparators.
- `math/alu.vhd` - generic ALU supporting arithmetic, logic, shift, and rotate operations.
- `math/ripplecadd.vhd`, `math/carry select/carry_sel.vhd`, and `math/Carry Generate Generic/carrygen_generic.vhd` - different adder architectures.
- `math/Booth Multiplier/BOOTHMUL.vhd` - structural Booth multiplier.
- `storage/Windowed Regfile/WRF.vhd` - windowed register-file top level, with control and management units.
- `mem/RAM.vhd` and `mem/ROM.vhd` - parameterized memory examples.
- `control units/` - alternative control-unit designs; each subdirectory includes an associated test bench and waveform PDF.

## Test benches and waveform examples

Several files named `tb_*.vhd` provide test benches for registers, the ALU, FSM
control units, and the windowed register file. The `control units/` and
`storage/Windowed Regfile/` directories also contain PDF waveform captures.

Test benches and the supporting entities/packages need to be compiled together.
Compiling an entire top-level directory with a VHDL tool is therefore preferable
to compiling a standalone file, for example:

```sh
ghdl -a basic/*.vhd
ghdl -a math/*.vhd
```

When using wildcard compilation, compile package declarations and component
dependencies before their users; directory order or architecture dependencies
may require individual or repeated `ghdl -a` commands.

## Notes

- The code predates some current VHDL library conventions and mixes behavioral,
  structural, generic, and test-bench styles.
- Some modules use IEEE packages and entity-specific package files, so add the
  relevant source directories to your simulator or synthesis tool.
- This repository does not include a unified build system or license file.

