Some simple interpreter benchmarks in three languages:

* Python
* Lua
* Q (mine)

Tested with CPython 3.15 and Lua 5.5 on Windows 64-bits.

````
ack         Ackermann function
binary      Binary Trees
bitops      Bit-counting
bubble      Bubble-sort
collatz     Count steps used within N=1 to 300K, and display progressive maximums
fann        Fannkuch
fib         Fibonacci
for         Empty for-loop
interp      Tiny VM interpreter on tiny program (inspired by r/Compilers thread)
manboy      Man or Boy test. This uses closures. Q does not have closures so they are emulated
nbody       N-Body (Python version may use slightly different algorithm)
nsieve      Prime number sieve algorithm
pythag      Count Pythagorean triples up to some limit
qsort       Sort 1M numbers
qsorts      Sort the same 1M numbers converted to strings first
search      Binary search I think
spectral    Spectral-Norm
while       Counting while-loop
````



