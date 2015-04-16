# GDSL

Instruction decoders are written in GDSL, a "Generic Decoder Specification Language". GDSL is a functional language whose syntax resembles that of ML. In the following, we use the term *specification* to denote an input GDSL program.

== Compiling a Specification ==

The GDSL compiler is invoked by calling **gdslc** with the set of files that make up the specification. File names usually end in **.ml**. The files of existing specifications reside in the **specifications** sub-directory. For instance, in order to compile the Atmel AVR decoder, one issues:

> ./gdslc specifications/basis/prelude.ml specifications/avr/avr.ml specifications/avr/avr-util.ml

This invocation generates a file called **gdsl.c** and **gdsl.h** which can be compiled to a C library that contains a function **obj_t gdsl_decode(state_t s,int_t config)** that implements the AVR instruction decoder. 

Translating several decoders will lead to C files that contain common function names, namely for the run-time functions and possibly for GDSL functions that are common to several decoders. Thus, linking several such C libraries will fail. One way to circumvent this name clash is a command-line parameter that allows to prefix all emitted functions with a specified string:

> ./gdslc --prefix=avr specifications/basis/prelude.ml specifications/avr/avr.ml specifications/avr/avr-util.ml

The call above will instruct the compiler to emit functions that all commence with *avr_* rather than *gdsl_*. This solution works but it still requires the analyser to statically dispatch to the various decoders that it links with. By default, we use a more dynamic variant in which we generate decoders that contain the same function names (those that commence with *gdsl_*) and then load one of these libraries dynamically. In order to build several libraries with different decoders, we do not add a prefix but simply emit each decoder into a different file:

> ./gdslc --output=gdsl-avr specifications/basis/prelude.ml specifications/avr/avr.ml specifications/avr/avr-util.ml

The last two calls will both generate the two files **gdsl-avr.h** and **gdsl.avr.c** but the former will contain functions commencing with the **avr_** prefix. The build infrastructure by default uses the latter variant.
