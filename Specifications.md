# Supported Architectures

Currently, there are specifications for the following architectures:

  * Intel x86: The decoder handles all 897 Intel instructions. It correctly distinguishes intermingled mandatory prefixes. The semantic translator offers translations for 440 instructions.

  * Atmel AVR 8-bit: A full decoder and semantic translator is available.

  * Texas Instruments MSP 430: An initial version of a decoder is available.

If you are interested in addressing other platforms, you should find the GDSL
language to be suitable to conveniently express any instruction set format. If
you do not think so, please let us know so that we can improve the language.
