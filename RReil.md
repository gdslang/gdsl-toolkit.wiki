<!---
summary description of RReil
-->

# RReil: An Intermediate Representation for Value Semantics

In order to perform any analysis of the disassembled instructions, each
instruction must be given a semantic interpretation. Given our own interest in
analyzing the possible values of registers and memory of a program, we provide a
*value semantics* for the decoded instructions. This semantics is expressed
using a small intermediate representation which itself is yet another mini
language. Specifically, our RReil language contains about 22 instructions and
suffices to express how the values of a program are computed. Other semantic
interpretations such as execution time or energy consumption are, of course,
possible as well, but RReil does not address theses aspects.

# Advantages of RReil

There are many intermediate representations that are specifically geared towards
expressing the semantics of assembler instructions. The design goal for RReil
was that relational tests can easily be recovered from a program and that the
size of the resulting RReil code can be reduced by performing cheap
optimizations. We detail the latter aspect below.

The translation into semantics can be done on an instruction-by-instruction
basis. However, the result of translating, say, an Intel *ADD* instruction
contains more than 10 RReil instructions which are necessary to express how the
various flags are affected by the `ADD` instruction. A more concise semantics
can be obtained by translating a whole basic block at a time, that is, all
instructions up to the next jump. The benefit is that a simple liveness analysis
can eliminate an assignment to a flag if it is later overwritten by yet another
assignment. Thus, if the basic block contains more than one instruction that
sets the standard carry, overflow, etc. flags, then all but the last assignments
to them can be removed. In order to get rid of the last flag assignments in the
basic block, the RReil optimizations check if the jump instruction at the end of
the basic block jumps to constant addresses. If so, the next basic block(s) are
examined if they will overwrite the flags without reading them. If this is the
case, even the last assignments to flags can be removed. The liveness
optimization can drastically reduce the size of the RReil code that needs to be
analyzed; for the Intel platform, we observed a code reduction by as much as
50%. One caveat is that the resulting semantics is not faithful anymore to the
actual system state since certain flags computations have been removed. Thus,
when expecting the program state at a given address, the state must be computed
using a non-optimized RReil semantics.

The liveness optimization is completely written in GDSL and only operates on
RReil code. Thus, is possible to apply this and other optimizations to any RReil
programs. In particular, the same optimizations that work for RReil semantics
obtained from translating Intel assembler can be applied to semantics obtained
from translating, say, ARM assembler. Moreover, as more optimizations are added,
all frontends benefit from the simpler intermediate representation.

# Papers

For more information on RReil, see our papers
[Precise Static Analysis of Binaries by Extracting Relational Information](http://www2.in.tum.de/bib/sepp11preciseDetails.html) and
[GDSL: A Universal Toolkit for Giving Semantics to Machine Language](http://www2.in.tum.de/bib/kranz13gdslDetails.html).
