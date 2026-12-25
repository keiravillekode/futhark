def is_palindrome (number: i64): bool =
  let (_, reversed) =
    loop (rest, reversed) = (number, 0) while rest > 0 do
      (rest / 10, reversed * 10 + rest % 10)
  in reversed == number

-- Every pair [a, b] with min <= a <= b <= max and a * b == product.
def factor_pairs (min: i64) (max: i64) (product: i64): [][2]i64 =
  (min...max)
  |> filter (\a -> product % a == 0 && a <= product / a && product / a <= max)
  |> map (\a -> [a, product / a])

def smallest (min: i64) (max: i64): (i64, [][2]i64) =
  let none = assert (min <= max) (max * max + 1)
  let best =
    -- No factor a can improve on best once a * a >= best.
    loop best = none for a in min...max do
      if a * a >= best then best
      else let (_, best) =
             loop (b, best) = (a, best) while b <= max && a * b < best do
               if is_palindrome (a * b) then (b, a * b) else (b + 1, best)
           in best
  in if best == none then (0, []) else (best, factor_pairs min max best)

def largest (min: i64) (max: i64): (i64, [][2]i64) =
  let none = assert (min <= max) (min * min - 1)
  let best =
    -- No factor a can improve on best once a * max <= best.
    loop best = none for a in max..max - 1...min do
      if a * max <= best then best
      else let (_, best) =
             loop (b, best) = (max, best) while b >= a && a * b > best do
               if is_palindrome (a * b) then (b, a * b) else (b - 1, best)
           in best
  in if best == none then (0, []) else (best, factor_pairs min max best)
