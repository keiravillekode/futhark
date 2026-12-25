# Instructions append

## Generic functions

`keep` and `discard` work on a list with elements of any type `t`, including lists.
The tests use them with numbers, strings and lists of numbers.

All the elements of a Futhark array have the same size, so the strings in a list are padded with spaces to a common length.

## Restrictions

Futhark's standard library provides `filter` and `partition`.
Solve this exercise without them, using other basic tools instead.
