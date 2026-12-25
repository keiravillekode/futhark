-- Each number is the sum of the number above it and the number to the left of
-- that one. The padding is zero, so it takes part in the sums without harm.
def rows (count: i64): [count][count]i64 =
  let first = tabulate count (\j -> i64.bool (j == 0))
  in loop triangle = replicate count first
     for i < count - 1 do
       let above = triangle[i]
       let below = tabulate count (\j -> if j == 0 then 1 else above[j - 1] + above[j])
       in triangle with [i + 1] = below
