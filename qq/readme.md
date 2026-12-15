### Getting QQ to Run on Linux



Files provided:

* *.q files are the simple benchmarks (it's not possible to run jpeg.q etc
because they use the standard library which is Windows-oriented)

* opcodes.m lists the bytecodes as defined in the source code QQ, in
  my sytems 'M' systems language. The bytecode language is called 'PCL'

* opcodes.m also shows 'pclrec', a struct that represents one byte instruction



There is also qq.c (note this is 80Kloc and 1.8MB), which is the QQ interpreter,
written in my 'M' language, transpiled into C.

But this is transpiled from its linear intermediate language is very poor quality.

Build under Linux as follows:
````
  gcc -O3 -s qq.c -oqq -lm -ldl -fno-strict-aliasing
````
(The -O3 is only important if running the programs here.)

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

Probably simplest is "-gen".

"-fixup" includes some fixes necessary to run the code,
but it also applies acceleration: some bytecode combinations are turned into
a special composite instruction (these are listed in opcodes.m), but as presented
they will give confusing output.

(Because the transformation has to be done in situ without shifting things around.

For example, the sequence:
````
  PUSHF a
  PUSHF b
  ADD
````
is turned into one ADDFF instruction, but by overwriting the opcode for the first
PUSH into ADDFF, but this still needs the inline operands from both pushes. It
will look like this:
````
  ADDFF a
   *PUSH b
   *ADD
````
The interpreter will know to skip those two ops. Sometimes such an op has to
call back to the regular version, for example to the original PUSHF; that still works,
(it bypass the dispatch part and jumps to PUSHF's handler code). The it executes
PUSHF/PUSHF/ADD as normal.

For JIT purposes however, such shenanigans are probably not need and will get in the way.)

