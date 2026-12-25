### Getting QQ to Run on Linux



Files provided:

* *.q files are the simple benchmarks (it's not possible to run jpeg.q etc
because they use the standard library which is Windows-oriented)

* opcodes.m lists the bytecodes as defined in the source code of QQ, written in
  my 'M' systems language. The bytecode language is called 'PCL'

* opcodes.m also shows 'pclrec', a struct that represents one bytecode instruction

There is also qq.c (note this is 80Kloc and 1.8MB), which is the QQ interpreter,
written in my 'M' language, transpiled into C.

But this is transpiled from its linear intermediate language so it is very poor quality.

Build under Linux as follows:
````
  gcc -O3 -s qq.c -oqq -lm -ldl -fno-strict-aliasing
````
(The -O3 is only important if timing the programs here. Despite this, programs may not run as fast as the versions in my language and with my compiler.)

This version excludes the standard libraries (needed for file I/O for example)
but will suffice to work with these benchmarks.

Test that all is well with:
````
./qq hello
````
(File extensions are not needed!)

To get PCL (bytecode) dumped, use one of these sets of options:

````
./qq -gen -pcl1 file
./qq -fixup -pcl2 file
./qq -no -fixup -pcl2 file
````
Output is written to qq.log.

Probably simplest is "-gen" to get an idea of how the instructions work.

"-fixup" includes some fixes necessary to run the code, but it also applies acceleration: some bytecode combinations are turned into
a special composite instruction (these are listed in opcodes.m), but as presented they will give confusing output. (Because the transformation has to be done in situ without shifting things around.)

"-no" turns off that acceleration. For JIT purposes those extended opcodes are probably not needed.

(This acceleration improves performance by around 30% across a set of 40 benchmarks.)
