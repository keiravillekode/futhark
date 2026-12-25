import "rational_numbers"

-- Add two positive rational numbers
-- ==
-- entry: add_i32
-- input  { 1i32 2i32 2i32 3i32 }
-- output { 7i32 6i32 }

-- Add a positive rational number and a negative rational number
-- ==
-- entry: add_i32
-- input  { 1i32 2i32 -2i32 3i32 }
-- output { -1i32 6i32 }

-- Add two negative rational numbers
-- ==
-- entry: add_i32
-- input  { -1i32 2i32 -2i32 3i32 }
-- output { -7i32 6i32 }

-- Add a rational number to its additive inverse
-- ==
-- entry: add_i32
-- input  { 1i32 2i32 -1i32 2i32 }
-- output { 0i32 1i32 }

-- Subtract two positive rational numbers
-- ==
-- entry: sub_i32
-- input  { 1i32 2i32 2i32 3i32 }
-- output { -1i32 6i32 }

-- Subtract a positive rational number and a negative rational number
-- ==
-- entry: sub_i32
-- input  { 1i32 2i32 -2i32 3i32 }
-- output { 7i32 6i32 }

-- Subtract two negative rational numbers
-- ==
-- entry: sub_i32
-- input  { -1i32 2i32 -2i32 3i32 }
-- output { 1i32 6i32 }

-- Subtract a rational number from itself
-- ==
-- entry: sub_i32
-- input  { 1i32 2i32 1i32 2i32 }
-- output { 0i32 1i32 }

-- Multiply two positive rational numbers
-- ==
-- entry: mul_i32
-- input  { 1i32 2i32 2i32 3i32 }
-- output { 1i32 3i32 }

-- Multiply a negative rational number by a positive rational number
-- ==
-- entry: mul_i32
-- input  { -1i32 2i32 2i32 3i32 }
-- output { -1i32 3i32 }

-- Multiply two negative rational numbers
-- ==
-- entry: mul_i32
-- input  { -1i32 2i32 -2i32 3i32 }
-- output { 1i32 3i32 }

-- Multiply a rational number by its reciprocal
-- ==
-- entry: mul_i32
-- input  { 1i32 2i32 2i32 1i32 }
-- output { 1i32 1i32 }

-- Multiply a rational number by 1
-- ==
-- entry: mul_i32
-- input  { 1i32 2i32 1i32 1i32 }
-- output { 1i32 2i32 }

-- Multiply a rational number by 0
-- ==
-- entry: mul_i32
-- input  { 1i32 2i32 0i32 1i32 }
-- output { 0i32 1i32 }

-- Divide two positive rational numbers
-- ==
-- entry: div_i32
-- input  { 1i32 2i32 2i32 3i32 }
-- output { 3i32 4i32 }

-- Divide a positive rational number by a negative rational number
-- ==
-- entry: div_i32
-- input  { 1i32 2i32 -2i32 3i32 }
-- output { -3i32 4i32 }

-- Divide two negative rational numbers
-- ==
-- entry: div_i32
-- input  { -1i32 2i32 -2i32 3i32 }
-- output { 3i32 4i32 }

-- Divide a rational number by 1
-- ==
-- entry: div_i32
-- input  { 1i32 2i32 1i32 1i32 }
-- output { 1i32 2i32 }

-- Absolute value of a positive rational number
-- ==
-- entry: abs_i32
-- input  { 1i32 2i32 }
-- output { 1i32 2i32 }

-- Absolute value of a positive rational number with negative numerator and denominator
-- ==
-- entry: abs_i32
-- input  { -1i32 -2i32 }
-- output { 1i32 2i32 }

-- Absolute value of a negative rational number
-- ==
-- entry: abs_i32
-- input  { -1i32 2i32 }
-- output { 1i32 2i32 }

-- Absolute value of a negative rational number with negative denominator
-- ==
-- entry: abs_i32
-- input  { 1i32 -2i32 }
-- output { 1i32 2i32 }

-- Absolute value of zero
-- ==
-- entry: abs_i32
-- input  { 0i32 1i32 }
-- output { 0i32 1i32 }

-- Absolute value of a rational number is reduced to lowest terms
-- ==
-- entry: abs_i32
-- input  { 2i32 4i32 }
-- output { 1i32 2i32 }

-- Raise a positive rational number to a positive integer power
-- ==
-- entry: exprational_i32
-- input  { 1i32 2i32 3i32 }
-- output { 1i32 8i32 }

-- Raise a negative rational number to a positive integer power
-- ==
-- entry: exprational_i32
-- input  { -1i32 2i32 3i32 }
-- output { -1i32 8i32 }

-- Raise a positive rational number to a negative integer power
-- ==
-- entry: exprational_i32
-- input  { 3i32 5i32 -2i32 }
-- output { 25i32 9i32 }

-- Raise a negative rational number to an even negative integer power
-- ==
-- entry: exprational_i32
-- input  { -3i32 5i32 -2i32 }
-- output { 25i32 9i32 }

-- Raise a negative rational number to an odd negative integer power
-- ==
-- entry: exprational_i32
-- input  { -3i32 5i32 -3i32 }
-- output { -125i32 27i32 }

-- Raise zero to an integer power
-- ==
-- entry: exprational_i32
-- input  { 0i32 1i32 5i32 }
-- output { 0i32 1i32 }

-- Raise one to an integer power
-- ==
-- entry: exprational_i32
-- input  { 1i32 1i32 4i32 }
-- output { 1i32 1i32 }

-- Raise a positive rational number to the power of zero
-- ==
-- entry: exprational_i32
-- input  { 1i32 2i32 0i32 }
-- output { 1i32 1i32 }

-- Raise a negative rational number to the power of zero
-- ==
-- entry: exprational_i32
-- input  { -1i32 2i32 0i32 }
-- output { 1i32 1i32 }

-- Raise a real number to a positive rational number
-- ==
-- entry: expreal_i32
-- input  { 8.0f64 4i32 3i32 }
-- output { 16.0f64 }

-- Raise a real number to a negative rational number
-- ==
-- entry: expreal_i32
-- input  { 9.0f64 -1i32 2i32 }
-- output { 0.3333333333333333f64 }

-- Raise a real number to a zero rational number
-- ==
-- entry: expreal_i32
-- input  { 2.0f64 0i32 1i32 }
-- output { 1.0f64 }

-- Reduce a positive rational number to lowest terms
-- ==
-- entry: reduce_i32
-- input  { 2i32 4i32 }
-- output { 1i32 2i32 }

-- Reduce places the minus sign on the numerator
-- ==
-- entry: reduce_i32
-- input  { 3i32 -4i32 }
-- output { -3i32 4i32 }

-- Reduce a negative rational number to lowest terms
-- ==
-- entry: reduce_i32
-- input  { -4i32 6i32 }
-- output { -2i32 3i32 }

-- Reduce a rational number with a negative denominator to lowest terms
-- ==
-- entry: reduce_i32
-- input  { 3i32 -9i32 }
-- output { -1i32 3i32 }

-- Reduce zero to lowest terms
-- ==
-- entry: reduce_i32
-- input  { 0i32 6i32 }
-- output { 0i32 1i32 }

-- Reduce an integer to lowest terms
-- ==
-- entry: reduce_i32
-- input  { -14i32 7i32 }
-- output { -2i32 1i32 }

-- Reduce one to lowest terms
-- ==
-- entry: reduce_i32
-- input  { 13i32 13i32 }
-- output { 1i32 1i32 }

-- zero has no sign to move, but the denominator must still become positive
-- Reduce zero with a negative denominator
-- ==
-- entry: reduce_i32
-- input  { 0i32 -6i32 }
-- output { 0i32 1i32 }

-- two minus signs cancel; the canonical data only tests this through abs, which hides the sign of the result
-- Reduce a rational number with a negative numerator and denominator to lowest terms
-- ==
-- entry: reduce_i32
-- input  { -4i32 -6i32 }
-- output { 2i32 3i32 }

-- the product of the denominators overflows i32, but their least common multiple does not
-- Add two rational numbers with a large common denominator
-- ==
-- entry: add_i32
-- input  { 1i32 100000i32 1i32 100000i32 }
-- output { 1i32 50000i32 }

-- the product of the denominators overflows i32, but their least common multiple does not
-- Subtract two rational numbers with large denominators that share a factor
-- ==
-- entry: sub_i32
-- input  { 1i32 60000i32 1i32 90000i32 }
-- output { 1i32 180000i32 }

-- the product of the numerators overflows i32, unless common factors are cancelled before multiplying
-- Multiply two rational numbers with large factors that cancel
-- ==
-- entry: mul_i32
-- input  { 1000000000i32 3i32 9i32 1000000000i32 }
-- output { 3i32 1i32 }

-- the product of the numerators overflows i32, unless common factors are cancelled before multiplying
-- Divide two rational numbers with large factors that cancel
-- ==
-- entry: div_i32
-- input  { 1000000000i32 3i32 -1000000000i32 7i32 }
-- output { -7i32 3i32 }

-- the module also works for i64, with values too big for i32
-- Reduce an i64 rational number to lowest terms
-- ==
-- entry: reduce_i64
-- input  { 6000000000i64 -9000000000i64 }
-- output { -2i64 3i64 }

-- the module also works for i64, with values too big for i32
-- Add two i64 rational numbers
-- ==
-- entry: add_i64
-- input  { 1i64 6000000000i64 1i64 3i64 }
-- output { 666666667i64 2000000000i64 }

-- the module also works for i64, with values too big for i32
-- Multiply two i64 rational numbers
-- ==
-- entry: mul_i64
-- input  { 5000000000i64 3i64 -9i64 10000000000i64 }
-- output { -3i64 2i64 }

-- the module also works for i64, with values too big for i32
-- Raise an i64 rational number to a negative integer power
-- ==
-- entry: exprational_i64
-- input  { -2i64 3i64 -35i64 }
-- output { -50031545098999707i64 34359738368i64 }

-- the module also works for i64, with values too big for i32
-- Raise a real number to an i64 rational number
-- ==
-- entry: expreal_i64
-- input  { 32.0f64 8000000000i64 10000000000i64 }
-- output { 16.0f64 }

module rational_i32 = mk_rational i32
module rational_i64 = mk_rational i64

entry add_i32 (a: i32) (b: i32) (c: i32) (d: i32): (i32, i32) =
  rational_i32.add (a, b) (c, d)

entry sub_i32 (a: i32) (b: i32) (c: i32) (d: i32): (i32, i32) =
  rational_i32.sub (a, b) (c, d)

entry mul_i32 (a: i32) (b: i32) (c: i32) (d: i32): (i32, i32) =
  rational_i32.mul (a, b) (c, d)

entry div_i32 (a: i32) (b: i32) (c: i32) (d: i32): (i32, i32) =
  rational_i32.div (a, b) (c, d)

entry abs_i32 (a: i32) (b: i32): (i32, i32) =
  rational_i32.abs (a, b)

entry reduce_i32 (a: i32) (b: i32): (i32, i32) =
  rational_i32.reduce (a, b)

entry exprational_i32 (a: i32) (b: i32) (n: i32): (i32, i32) =
  rational_i32.exprational (a, b) n

entry expreal_i32 (x: f64) (a: i32) (b: i32): f64 =
  rational_i32.expreal x (a, b)

entry add_i64 (a: i64) (b: i64) (c: i64) (d: i64): (i64, i64) =
  rational_i64.add (a, b) (c, d)

entry sub_i64 (a: i64) (b: i64) (c: i64) (d: i64): (i64, i64) =
  rational_i64.sub (a, b) (c, d)

entry mul_i64 (a: i64) (b: i64) (c: i64) (d: i64): (i64, i64) =
  rational_i64.mul (a, b) (c, d)

entry div_i64 (a: i64) (b: i64) (c: i64) (d: i64): (i64, i64) =
  rational_i64.div (a, b) (c, d)

entry abs_i64 (a: i64) (b: i64): (i64, i64) =
  rational_i64.abs (a, b)

entry reduce_i64 (a: i64) (b: i64): (i64, i64) =
  rational_i64.reduce (a, b)

entry exprational_i64 (a: i64) (b: i64) (n: i64): (i64, i64) =
  rational_i64.exprational (a, b) n

entry expreal_i64 (x: f64) (a: i64) (b: i64): f64 =
  rational_i64.expreal x (a, b)
