import "complex_numbers"

-- Real part of a purely real number
-- ==
-- entry: real_f64
-- input  { 1.0f64 0.0f64 }
-- output { 1.0f64 }

-- Real part of a purely imaginary number
-- ==
-- entry: real_f64
-- input  { 0.0f64 1.0f64 }
-- output { 0.0f64 }

-- Real part of a number with real and imaginary part
-- ==
-- entry: real_f64
-- input  { 1.0f64 2.0f64 }
-- output { 1.0f64 }

-- Imaginary part of a purely real number
-- ==
-- entry: imaginary_f64
-- input  { 1.0f64 0.0f64 }
-- output { 0.0f64 }

-- Imaginary part of a purely imaginary number
-- ==
-- entry: imaginary_f64
-- input  { 0.0f64 1.0f64 }
-- output { 1.0f64 }

-- Imaginary part of a number with real and imaginary part
-- ==
-- entry: imaginary_f64
-- input  { 1.0f64 2.0f64 }
-- output { 2.0f64 }

-- Imaginary unit
-- ==
-- entry: mul_f64
-- input  { 0.0f64 1.0f64 0.0f64 1.0f64 }
-- output { -1.0f64 0.0f64 }

-- Add purely real numbers
-- ==
-- entry: add_f64
-- input  { 1.0f64 0.0f64 2.0f64 0.0f64 }
-- output { 3.0f64 0.0f64 }

-- Add purely imaginary numbers
-- ==
-- entry: add_f64
-- input  { 0.0f64 1.0f64 0.0f64 2.0f64 }
-- output { 0.0f64 3.0f64 }

-- Add numbers with real and imaginary part
-- ==
-- entry: add_f64
-- input  { 1.0f64 2.0f64 3.0f64 4.0f64 }
-- output { 4.0f64 6.0f64 }

-- Subtract purely real numbers
-- ==
-- entry: sub_f64
-- input  { 1.0f64 0.0f64 2.0f64 0.0f64 }
-- output { -1.0f64 0.0f64 }

-- Subtract purely imaginary numbers
-- ==
-- entry: sub_f64
-- input  { 0.0f64 1.0f64 0.0f64 2.0f64 }
-- output { 0.0f64 -1.0f64 }

-- Subtract numbers with real and imaginary part
-- ==
-- entry: sub_f64
-- input  { 1.0f64 2.0f64 3.0f64 4.0f64 }
-- output { -2.0f64 -2.0f64 }

-- Multiply purely real numbers
-- ==
-- entry: mul_f64
-- input  { 1.0f64 0.0f64 2.0f64 0.0f64 }
-- output { 2.0f64 0.0f64 }

-- Multiply purely imaginary numbers
-- ==
-- entry: mul_f64
-- input  { 0.0f64 1.0f64 0.0f64 2.0f64 }
-- output { -2.0f64 0.0f64 }

-- Multiply numbers with real and imaginary part
-- ==
-- entry: mul_f64
-- input  { 1.0f64 2.0f64 3.0f64 4.0f64 }
-- output { -5.0f64 10.0f64 }

-- Divide purely real numbers
-- ==
-- entry: div_f64
-- input  { 1.0f64 0.0f64 2.0f64 0.0f64 }
-- output { 0.5f64 0.0f64 }

-- Divide purely imaginary numbers
-- ==
-- entry: div_f64
-- input  { 0.0f64 1.0f64 0.0f64 2.0f64 }
-- output { 0.5f64 0.0f64 }

-- Divide numbers with real and imaginary part
-- ==
-- entry: div_f64
-- input  { 1.0f64 2.0f64 3.0f64 4.0f64 }
-- output { 0.44f64 0.08f64 }

-- Absolute value of a positive purely real number
-- ==
-- entry: abs_f64
-- input  { 5.0f64 0.0f64 }
-- output { 5.0f64 }

-- Absolute value of a negative purely real number
-- ==
-- entry: abs_f64
-- input  { -5.0f64 0.0f64 }
-- output { 5.0f64 }

-- Absolute value of a purely imaginary number with positive imaginary part
-- ==
-- entry: abs_f64
-- input  { 0.0f64 5.0f64 }
-- output { 5.0f64 }

-- Absolute value of a purely imaginary number with negative imaginary part
-- ==
-- entry: abs_f64
-- input  { 0.0f64 -5.0f64 }
-- output { 5.0f64 }

-- Absolute value of a number with real and imaginary part
-- ==
-- entry: abs_f64
-- input  { 3.0f64 4.0f64 }
-- output { 5.0f64 }

-- Conjugate a purely real number
-- ==
-- entry: conjugate_f64
-- input  { 5.0f64 0.0f64 }
-- output { 5.0f64 0.0f64 }

-- Conjugate a purely imaginary number
-- ==
-- entry: conjugate_f64
-- input  { 0.0f64 5.0f64 }
-- output { 0.0f64 -5.0f64 }

-- Conjugate a number with real and imaginary part
-- ==
-- entry: conjugate_f64
-- input  { 1.0f64 1.0f64 }
-- output { 1.0f64 -1.0f64 }

-- Euler's identity/formula
-- ==
-- entry: exp_f64
-- input  { 0.0f64 3.141592653589793f64 }
-- output { -1.0f64 0.0f64 }

-- Exponential of 0
-- ==
-- entry: exp_f64
-- input  { 0.0f64 0.0f64 }
-- output { 1.0f64 0.0f64 }

-- Exponential of a purely real number
-- ==
-- entry: exp_f64
-- input  { 1.0f64 0.0f64 }
-- output { 2.718281828459045f64 0.0f64 }

-- Exponential of a number with real and imaginary part
-- ==
-- entry: exp_f64
-- input  { 0.6931471805599453f64 3.141592653589793f64 }
-- output { -2.0f64 0.0f64 }

-- Exponential resulting in a number with real and imaginary part
-- ==
-- entry: exp_f64
-- input  { 0.34657359027997264f64 0.7853981633974483f64 }
-- output { 1.0f64 1.0f64 }

-- Add real number to complex number
-- ==
-- entry: add_f64
-- input  { 1.0f64 2.0f64 5.0f64 0.0f64 }
-- output { 6.0f64 2.0f64 }

-- Add complex number to real number
-- ==
-- entry: add_f64
-- input  { 5.0f64 0.0f64 1.0f64 2.0f64 }
-- output { 6.0f64 2.0f64 }

-- Subtract real number from complex number
-- ==
-- entry: sub_f64
-- input  { 5.0f64 7.0f64 4.0f64 0.0f64 }
-- output { 1.0f64 7.0f64 }

-- Subtract complex number from real number
-- ==
-- entry: sub_f64
-- input  { 4.0f64 0.0f64 5.0f64 7.0f64 }
-- output { -1.0f64 -7.0f64 }

-- Multiply complex number by real number
-- ==
-- entry: mul_f64
-- input  { 2.0f64 5.0f64 5.0f64 0.0f64 }
-- output { 10.0f64 25.0f64 }

-- Multiply real number by complex number
-- ==
-- entry: mul_f64
-- input  { 5.0f64 0.0f64 2.0f64 5.0f64 }
-- output { 10.0f64 25.0f64 }

-- Divide complex number by real number
-- ==
-- entry: div_f64
-- input  { 10.0f64 100.0f64 10.0f64 0.0f64 }
-- output { 1.0f64 10.0f64 }

-- Divide real number by complex number
-- ==
-- entry: div_f64
-- input  { 5.0f64 0.0f64 1.0f64 1.0f64 }
-- output { 2.5f64 -2.5f64 }

-- the module also works when the components are f32
-- Multiply numbers with f32 components
-- ==
-- entry: mul_f32
-- input  { 1.5f32 -2.0f32 -0.5f32 4.0f32 }
-- output { 7.25f32 7.0f32 }

-- the module also works when the components are f32
-- Divide numbers with f32 components
-- ==
-- entry: div_f32
-- input  { 7.25f32 7.0f32 -0.5f32 4.0f32 }
-- output { 1.5f32 -2.0f32 }

-- the module also works when the components are f32
-- Absolute value of a number with f32 components
-- ==
-- entry: abs_f32
-- input  { -8.0f32 15.0f32 }
-- output { 17.0f32 }

-- the module also works when the components are f32
-- Exponential of a number with f32 components
-- ==
-- entry: exp_f32
-- input  { 0.6931471805599453f32 1.5707963267948966f32 }
-- output { 0.0f32 2.0f32 }

module complex_f64 = mk_complex f64
module complex_f32 = mk_complex f32

entry real_f64 (a: f64) (b: f64): f64 =
  complex_f64.real (a, b)

entry imaginary_f64 (a: f64) (b: f64): f64 =
  complex_f64.imaginary (a, b)

entry abs_f64 (a: f64) (b: f64): f64 =
  complex_f64.abs (a, b)

entry conjugate_f64 (a: f64) (b: f64): (f64, f64) =
  complex_f64.conjugate (a, b)

entry exp_f64 (a: f64) (b: f64): (f64, f64) =
  complex_f64.exp (a, b)

entry add_f64 (a: f64) (b: f64) (c: f64) (d: f64): (f64, f64) =
  complex_f64.add (a, b) (c, d)

entry sub_f64 (a: f64) (b: f64) (c: f64) (d: f64): (f64, f64) =
  complex_f64.sub (a, b) (c, d)

entry mul_f64 (a: f64) (b: f64) (c: f64) (d: f64): (f64, f64) =
  complex_f64.mul (a, b) (c, d)

entry div_f64 (a: f64) (b: f64) (c: f64) (d: f64): (f64, f64) =
  complex_f64.div (a, b) (c, d)

entry real_f32 (a: f32) (b: f32): f32 =
  complex_f32.real (a, b)

entry imaginary_f32 (a: f32) (b: f32): f32 =
  complex_f32.imaginary (a, b)

entry abs_f32 (a: f32) (b: f32): f32 =
  complex_f32.abs (a, b)

entry conjugate_f32 (a: f32) (b: f32): (f32, f32) =
  complex_f32.conjugate (a, b)

entry exp_f32 (a: f32) (b: f32): (f32, f32) =
  complex_f32.exp (a, b)

entry add_f32 (a: f32) (b: f32) (c: f32) (d: f32): (f32, f32) =
  complex_f32.add (a, b) (c, d)

entry sub_f32 (a: f32) (b: f32) (c: f32) (d: f32): (f32, f32) =
  complex_f32.sub (a, b) (c, d)

entry mul_f32 (a: f32) (b: f32) (c: f32) (d: f32): (f32, f32) =
  complex_f32.mul (a, b) (c, d)

entry div_f32 (a: f32) (b: f32) (c: f32) (d: f32): (f32, f32) =
  complex_f32.div (a, b) (c, d)
