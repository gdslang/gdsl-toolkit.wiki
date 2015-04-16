# Intel Benchmarks

The following benchmarks show the x86 decoder performance using different GDSL compiler optimization configurations. We used the **clang** binary (which has got a size of 11Mb) as input:

| *Optimization Options* | *Lines of C Code* | *Exe Size (with -O0)* | *Time (with -O0)* | *Exe Size (with -O2)* | *Time (with -O2)* | *avg. Heap Residency* | *max. Heap Residency* | *C Sources (GDSL Compiler Output)* |
| ---------------------- | ----------------- | --------------------- | ----------------- | --------------------- | ----------------- | --------------------- | --------------- | ---------------------------------- |
| all optimizations  |  36k  |  511kb  |  3.6s  |  295kb  |  1.1s  |  1.0kb  |  2.5kb | [source](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/all/gdsl.c?repo=wiki) [header](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/all/gdsl.h?repo=wiki) |
| all w/o unboxed records  |  36k  |  499kb  |  4.0s  |  284kb  |  1.2s  |  1.1kb  |  3.14kb | [source](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-unboxed-records/gdsl.c?repo=wiki) [header](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-unboxed-records/gdsl.h?repo=wiki) |
| all w/o type refinement  |  41k  |  855kb  |  5.4s  |  719kb  |  1.5s  |  1.9kb  |  6.2kb | [source](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-refinement/gdsl.c?repo=wiki) [header](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-refinement/gdsl.h?repo=wiki) |
| all w/o fixed records  |  37k  |  605kb  |  9.9s  |  388kb  |  3.7s  |  4.6kb  |  10.9kb | [source](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-fixed-records/gdsl.c?repo=wiki) [header](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-fixed-records/gdsl.h?repo=wiki) |
| all w/o fixed records and w/o type refinement  |  42k  |  945kb  |  11.4s  |  764kb  |  3.8s  |  5.3kb  |  14.4kb | [source](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-fixed-records-no-refinement/gdsl.c?repo=wiki source) [header](http://code.google.com/p/gdsl-toolkit/source/browse/decoders/no-fixed-records-no-refinement/gdsl.h?repo=wiki) |

We compared the performance of the GDSL decoder to Intel's XED decoder which is one of the [fastest openly-available decoders for Intel x86](http://www2.in.tum.de/bib/kranz13gdslDetails.html):

| *Decoder*      | *Time* | *Decodable Instruction Count* | *Exe Size* |
| -------------- | ------ | ----------------------------- | ---------- |
| XED 2.12       | 1.2s   | 2667248                       | 1344kb     |
| XED 2.11       | 1.7s   | 2667248                       | 1024kb     |
| GDSL optimized | 1.1s   | 2667248                       | 295kb      |
