module mk_rational (T: integral) = {
  type rational = (T.t, T.t)

  def reduce (r: rational): rational = ???

  def add (r1: rational) (r2: rational): rational = ???

  def sub (r1: rational) (r2: rational): rational = ???

  def mul (r1: rational) (r2: rational): rational = ???

  def div (r1: rational) (r2: rational): rational = ???

  def abs (r: rational): rational = ???

  def exprational (r: rational) (n: T.t): rational = ???

  def expreal (x: f64) (r: rational): f64 = ???
}
