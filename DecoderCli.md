# Name

decoder-cli - command line tool that invokes a GDSL decoder

# Synopsis

**decoder-cli** [-m] [-d]

# Description

The **decoder-cli** tool reads a machine instruction given as a sequence of
hexadecimal constants from its standard input and afterwards calls a GDSL
decoding function in order to decode it. The result is printed using the
associated GDSL pretty printer. The tool can either be compiled to be
generically usable with any decoder or to be tied to X86.

# Command Line Options

| *Option* | *Description*                                                                            |
|:--------:| ---------------------------------------------------------------------------------------- |
| -m       | (X86 version only) Configure the decoder to use mode32 instead of mode64                 |
| -d       | (X86 version only) Configure the decoder not to use 32 bits as the standard operand size |
