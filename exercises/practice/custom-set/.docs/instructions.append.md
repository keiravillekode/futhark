# Instructions append

## Representation

Futhark has no way to hide how a value is built from the tests, so this exercise fixes the representation.
A set is an array that holds each element once, in ascending order.
`from_array` makes a set from an array that may be in any order and may contain duplicates.
All the other functions are given sets, and those that return a set must return it in the same form.

## Generic functions

The functions work for every element type that can be put in order.
Futhark has no type classes, so the ordering is passed as the first argument: `lte x y` is true when `x` is less than or equal to `y`.
For example, a set of `i32` uses `(i32.<=)`.
Two elements are the same when `lte x y` and `lte y x` are both true.

Use only `lte` to compare elements.
The tests use numbers, characters and pairs as elements, and also sets of numbers kept in descending order by passing `(i32.>=)`.
