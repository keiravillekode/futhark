-- The size parameters say how long each result is.
def list_append [n] [m] 't (xs: [n]t) (ys: [m]t): [n + m]t =
  tabulate (n + m) (\i -> if i < n then xs[i] else ys[i - n])

def list_concat [n] [m] 't (xss: [n][m]t): [n * m]t =
  -- When the lists are empty there is nothing to index, but the compiler may
  -- still move the division out of the function, so avoid dividing by zero.
  let width = i64.max 1 m
  in tabulate (n * m) (\i -> xss[i / width, i % width])

-- First find where the wanted elements are, then fetch them.
def list_filter [n] 't (p: t -> bool) (xs: [n]t): []t =
  let (indices, count) =
    loop (indices, count) = (replicate n 0, 0)
    for i < n do
      if p xs[i]
      then (indices with [count] = i, count + 1)
      else (indices, count)
  in tabulate count (\j -> xs[indices[j]])

def list_length [n] 't (_: [n]t): i64 =
  n

def list_map [n] 'a 'b (f: a -> b) (xs: [n]a): [n]b =
  tabulate n (\i -> f xs[i])

def list_foldl [n] 'a 'b (f: b -> a -> b) (initial: b) (xs: [n]a): b =
  loop acc = initial for i < n do
    f acc xs[i]

def list_foldr [n] 'a 'b (f: a -> b -> b) (initial: b) (xs: [n]a): b =
  loop acc = initial for i < n do
    f xs[n - 1 - i] acc

def list_reverse [n] 't (xs: [n]t): [n]t =
  tabulate n (\i -> xs[n - 1 - i])
