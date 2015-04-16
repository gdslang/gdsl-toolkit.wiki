# Introduction

This page describes the decoder and the translation into RReil for the Intel x86 instruction set. The modules handle both, 32- and 64-bit modes. Real- and protected modes are not handled by the semantics.

# Decoder

The instruction decoder handles all instructions that Intel defines in the instruction manual of 2013. No future extension such as transactional memory and vector operations on 512 bits are supported yet.


# Value Semantics

For the sake of program analysis, we provide a translation of the large Intel instruction set into an intermediate language called RReil which has about 22 instructions. 

Currently, a translation of about 440 of the 897 Intel instructions exists. Not handled are floating-point instructions and instructions that affect the internal state of the processor, change the current privilege level or that are simply too complex to be translated to RReil, such as encryption instructions. The unsupported instructions currently return semantics that sets the target register to an undefined value. This behavior is not very useful and future work will improve on this situation in two ways:

  1. In order to handle floating-point instructions, new RReil instructions need to be added that explicitly or implicitly perform rounding and the setting of the various IEEE flags. The exact design has yet to be determined.

  2. Other instructions will be translated into a special primitive construct that features a string to identify a primitive and arguments and return values. A program analysis can then implement the primitive or merely set the return values to undefined.

RReil code operates on so-called memory regions that a contiguous sequences of bits. Each distinct, non-overlapping Intel register is mapped to one memory region whereas the various sizes and offsets of standard registers are translated to the same memory region. For instance, *RAX*, *EAX*, *AX*, *AH*, *AL* all translate to the memory region *A*. On the contrary, the flags register is one memory region with the overflow and carry flag being translated to a specific bit in that memory region.

Rather than assuming that segment registers are 16-bit keys into a segment table, the translation assumes that they are 32/64 bit registers that represent the entries in the table.
