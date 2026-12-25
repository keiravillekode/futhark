# Instructions append

## Input and output format

In Futhark, multi-dimensional arrays are always regular: inner arrays all have the same length.
So the texts are given as the rows of a two-dimensional array, where shorter texts are padded at the end with spaces.

A text is an array of bytes, and only the ASCII letters `a` to `z` and `A` to `Z` are counted.

The result is an array of 26 counts: first the number of times `a` or `A` occurs, then `b` or `B`, and so on.

## Parallelism

Futhark has no threads to start or locks to take.
Instead, parallelism comes from its array combinators, such as `map`, `reduce`, `reduce_by_index` and `hist`.
A solution built from these is parallel when it is compiled with a parallel backend, such as `multicore`, `opencl` or `cuda`.
A solution that uses a `loop` to go through the texts or their characters is sequential.
Unfortunately, the tests cannot tell the difference.
