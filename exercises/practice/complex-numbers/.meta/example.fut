module mk_complex (T: real) = {
  type complex = (T.t, T.t)

  def real ((a, _): complex): T.t = a

  def imaginary ((_, b): complex): T.t = b

  def add ((a, b): complex) ((c, d): complex): complex =
    T.((a + c, b + d))

  def sub ((a, b): complex) ((c, d): complex): complex =
    T.((a - c, b - d))

  def mul ((a, b): complex) ((c, d): complex): complex =
    T.((a * c - b * d, b * c + a * d))

  def div ((a, b): complex) ((c, d): complex): complex =
    let divisor = T.(c * c + d * d)
    in T.(((a * c + b * d) / divisor, (b * c - a * d) / divisor))

  def abs ((a, b): complex): T.t =
    T.(sqrt (a * a + b * b))

  def conjugate ((a, b): complex): complex =
    (a, T.neg b)

  def exp ((a, b): complex): complex =
    T.((exp a * cos b, exp a * sin b))
}
