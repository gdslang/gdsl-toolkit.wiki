# Introduction

This page briefly describes the decoder and the translation into RReil for the MIPS32 instruction set. Currently supported are the latest releases Revision 5 and Revision 6 of the 32 bit MIPS architecture. Developing this frontend was part of the Bachelor's thesis of Benedikt Geßele. In order to get a more detailed insight into the implementation and evaluation of this frontend, [you can download and read the thesis by clicking here](https://github.com/gdslang/gdsl-toolkit/wiki/doc/thesis_gessele.pdf)

# Decoder

The instruction decoder handles all instructions that MIPS32 defines in the instruction manual of revision 5 and 6.


# Value Semantics

Currently, a translation of more than half of the 220 instructions exists. Not handled are floating-point instructions and instructions that affect the internal state of the processor or change the current privilege level.
