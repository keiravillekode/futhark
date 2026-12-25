module mk_rational (T: integral) = {
  type rational = (T.t, T.t)

  local def zero: T.t = T.i32 0

  -- The greatest common divisor, which is never negative.
  local def gcd (a: T.t) (b: T.t): T.t =
    let (a, _) =
      loop (a, b) = (T.abs a, T.abs b) while b T.!= zero do
        (b, a T.% b)
    in a

  def reduce ((a, b): rational): rational =
    let divisor = if b T.< zero then T.neg (gcd a b) else gcd a b
    in T.((a / divisor, b / divisor))

  -- Dividing by common factors before multiplying, here and in `mul`,
  -- avoids overflow when the result is small enough to be represented.
  def add ((a1, b1): rational) ((a2, b2): rational): rational =
    let divisor = gcd b1 b2
    let (c1, c2) = T.((b2 / divisor, b1 / divisor))
    in reduce T.((a1 * c1 + a2 * c2, b1 * c1))

  def sub (r1: rational) ((a2, b2): rational): rational =
    add r1 (T.neg a2, b2)

  def mul ((a1, b1): rational) ((a2, b2): rational): rational =
    let (a1, b2) = reduce (a1, b2)
    let (a2, b1) = reduce (a2, b1)
    in reduce T.((a1 * a2, b1 * b2))

  def div (r1: rational) ((a2, b2): rational): rational =
    mul r1 (b2, a2)

  def abs (r: rational): rational =
    let (a, b) = reduce r
    in (T.abs a, b)

  def exprational ((a, b): rational) (n: T.t): rational =
    if n T.>= zero
    then reduce T.((a ** n, b ** n))
    else reduce T.((b ** neg n, a ** neg n))

  def expreal (x: f64) ((a, b): rational): f64 =
    x ** (f64.i64 (T.to_i64 a) / f64.i64 (T.to_i64 b))
}
