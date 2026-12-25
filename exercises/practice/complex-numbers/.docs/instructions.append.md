# Instructions append

## A parametric module

Futhark has several types of real numbers, such as `f32` and `f64`.
So that complex numbers can be built from any of them, the solution is a parametric module, `mk_complex`.
Its parameter `T` is a module that implements the built-in module type `real`, which `f32` and `f64` both do.
The tests apply it to both: `module complex_f64 = mk_complex f64`.

Inside `mk_complex` the type of a real number is `T.t`, and a complex number is a pair `(real part, imaginary part)`.
The usual operators only work on built-in types, so use the ones `T` provides, such as `T.+`, `T.sqrt` and `T.cos`.
You can write `x T.+ y`, or open `T` for a whole expression: `T.(x + y)`.
To turn a constant into a `T.t`, use a conversion function such as `T.i32 2` or `T.f64 0.5`.

## Real numbers

The tests pass a real number `x` as the complex number `(x, 0)`.
