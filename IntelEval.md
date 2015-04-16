# Validation Software

The decoder and semantic translator specifications for the Intel architecture
are quite extensive. Therefore, we developed a debugging tool (the
**x86-test-runner**) that eases the detection of programming errors. The tool uses
an x86 instruction generator in order to generate test cases. The correct
behaviour of the decoder and the translator for these tests is then checked
automatically by executing the generated instructions on an Intel processor and
comparing the effects to the effects collected from the output of an RReil
simulator.

# Statistical Data

By now (25.10.2013) we fixed about 70 bugs found using the **x86-test-runner**.
Besides helping the programmer to find bugs, the approach can also be used to
collect statistical data. For this, a similar tool (**x86-test-stats-runner**) is
available that allows to evaluate the current development status. The tool runs
a large number (here: 1 million) test cases and displays statistics on the
number of errors detected.

The following table contains such statistical data for the current
specifications:

| *Error*                              | *Rate* | *Description* |
| ------------------------------------ | ------ | ------------- |
| no error                             | 50.8%  | no error indicates a successful test |
| simulation error / unknown primitive | 34.2%  | an error indicating the generation of an instruction for which semantics is not yet implemented |
| execution error / mapping error      | 1.0%   | the instruction test was aborted since the instruction tries to access a memory address that can't be accessed |
| execution error / signal or crash    | 12.4%  | the execution of the instruction to be tested led to an exception; this either indicates insufficient privileges or an invalid semantics |
| tbgen error                          | 1.1%   | this error indicates that the given instruction uses operand types not supported by the test software |
| comparison error                     | 0.01%  | this error is caused by a effect comparison mismatch and therefore strongly indicates a wrong decoder or semantic translation |
| other errors                         | 0.49%  |  |

The statistics tool also prints information about the success rate depending on
the CPU features required:

| *CPU Feature* | *Success Rate* |
| ------------- | -------------- |
| NONE          | 57.6%          |
| AES           | 0.00%          |
| AVX           | 39.2%          |
| F16C          | 0.0%           |
| INVPCID       | 0.0%           |
| MMX           | 62.8%          |
| CLMUL         | 39.2%          |
| RDRAND        | 0.0%           |
| FSGSBASE      | 0.0%           |
| SSE           | 13.7%          |
| SSE2          | 24.4%          |
| SSE3          | 1.8%           |
| SSE4_1        | 27.7%          |
| SSE4_2        | 6.5%           |
| SSSE3         | 55.4%          |
| XSAVEOPT      | 0.0%           |
