# GDSL Hacker's Corner

The GDSL toolkit consist of multiple parts:

  * The GDSL compiler
  * Specifications for instruction decoders and corresponding semantic translators
  * A _multiplex library_ that allows an application to load a decoder as shared library at runtime.

Inside the repository, there is more:

  * Demo applications
  * Libraries

# The following information is *stale*

When compiling the toolkit one specific decoder and semantic translator is
generated. Depending on the host environment a range of demo applications and
libraries are built. While is the decoder is always installed when issuing a
"make install", installing the demos and libraries is optional. Note that the
compiler itself is currently not installed.

## Demo Applications

The toolkit includes a number of demo applications that show how to interface
between C and GDSL programs and demonstrate the functionality offered by the
given specifications. The following demo applications are included:

| *Tool name*                                  | *Description* |
| -------------------------------------------- | ------------- |
| [decoder-cli](DecoderCli)                    | A command line instruction decoder |
| [semantics-cli](SemanticsCli)                | A command line instruction decoder and semantic translator |
| [semantics-opt](SemanticsOpt)                | A command line tool that decodes binary instructions, translates them into RReil and optimizes the result |
| [semantics-cli-dynamic](SemanticsCliDynamic) | Like semantics-cli, but allows to dynamically load an architecture-specific frontend at runtime |
| [semantics-cif-cli](SemanticsCifCli)         | A tool demonstrating the RReil C interface |
| [sweep](Sweep)                               | A tool that is able to decoder and translate binary files (with and without an ELF header); the tool records its runtime |
| [liveness-sweep](LivenessSweep)              | A demonstration and benchmarking tool for the liveness analysis performed on RReil code |
| [x86-test-runner](X86TestRunner)             | A [debugging tool for the X86 specification](IntelEval) which uses automatic test case generation |
| [x86-test-stats-runner](X86TestStatsRunner)  | A [correctness evaluation tool for the X86 specification](IntelEval) which uses automatic test case generation |

## Libraries

In order to enhance code reuseability, the tools share parts of their
implementation using libraries. The libraries can also be used by other
applications that need to interface with a GDSL decoder or semantic translator.
The following libraries are included:

| *Library name*                        | *Description* |
| ------------------------------------- | ------------- |
| [libutil](LibUtil)                    | A utility library that contains shared functionality which is independent from the GDSL toolkit |
| [libreadhex](LibReadhex)              | A library that facilitates the reading of formatted input |
| [libmemstream](LibMemstream)          | The POSIX memstream library for BSD (http://piumarta.com/software/memstream) |
| [libgdwrap](LibGdwrap)                | A legacy GDSL interface wrapper library |
| [libgdsl-multiplex](LibGdslMultiplex) | A C library allowing an application to dynamically load GDSL decoders and semantic translators at runtime |
| [libcgdsl](LibCgdsl)                  | A C library containing data structures and functions for the RReil intermediate language as well as for interfacing with the decoder and the translator |
| [libcppgdsl](LibCppgdsl)              | A C++ library containing data structures and functions for the RReil intermediate language as well as for interfacing with the decoder and the translator |
| [libjgdsl](LibJgdsl)                  | A Java library containing data structures and functions for the RReil intermediate language as well as for interfacing with the decoder and the translator |
| [libx86](LibX86)                      | A C library that eases the interfacing between that GDSL X86 decoder and user applications |
| [libx86-tester](LibTester)            | A library that forms the core of the [x86-test-runner](X86TestRunner) tool |
| [libx86-generator](LibGenerator)      | A simple X86 instruction generator |
