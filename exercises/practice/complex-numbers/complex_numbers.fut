module mk_complex (T: real) = {
  type complex = (T.t, T.t)

  def real (z: complex): T.t = ???

  def imaginary (z: complex): T.t = ???

  def add (z1: complex) (z2: complex): complex = ???

  def sub (z1: complex) (z2: complex): complex = ???

  def mul (z1: complex) (z2: complex): complex = ???

  def div (z1: complex) (z2: complex): complex = ???

  def abs (z: complex): T.t = ???

  def conjugate (z: complex): complex = ???

  def exp (z: complex): complex = ???
}
