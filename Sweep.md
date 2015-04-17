# Name

sweep - decode and translate a file and collect statistical data

# Synopsis

**sweep** file offset length

**sweep** elf-file

# Description

The **sweep** tool reads machine instructions from a file and afterwards calls
GDSL decoding and translation functions in order to decode and translate them.
The user may either specify the byte range of the file to process manually or
use an ELF file (in this case the instructions are taken from the .text
section). The result is printed using the associated GDSL pretty printer. In the
end, the tool outputs statistics about the time and memory consumption.

# Command Line Options

| *Option* | *Description* |
| -------- | ------------- |
| file     | the path to the file to work with |
| offset   | a byte offset into the file |
| length   | the number of bytes to decode |
| elf-file | the path to the ELF file to work with |
