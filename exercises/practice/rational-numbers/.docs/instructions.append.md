# Instructions append

## A parametric module

Futhark has several types of integers, such as `i32` and `i64`.
So that rational numbers can be built from any of them, the solution is a parametric module, `mk_rational`.
Its parameter `T` is a module that implements the built-in module type `integral`, which `i32` and `i64` both do.
The tests apply it to both: `module rational_i64 = mk_rational i64`.

Inside `mk_rational` the type of an integer is `T.t`, and a rational number is a pair `(numerator, denominator)`.
The usual operators only work on built-in types, so use the ones `T` provides, such as `T.+`, `T.%` and `T.abs`.
You can write `x T.+ y`, or open `T` for a whole expression: `T.(x + y)`.
To turn a constant into a `T.t`, use a conversion function such as `T.i32 0`.

## Operations

Every function that returns a rational number returns it reduced to lowest terms, with a positive denominator.
The arguments are not necessarily reduced.

`exprational r n` raises the rational number `r` to the integer power `n`.
`expreal x r` raises the real number `x` to the rational power `r`.
Raising a rational number to a real power is not tested.

## Overflow

Futhark integers have a fixed size, and arithmetic that overflows wraps around silently.
Some tests have a result that fits in an `i32`, although the formulas in the instructions would overflow on the way there.
To pass them, `add`, `sub`, `mul` and `div` should divide by common factors before they multiply.
