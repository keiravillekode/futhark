type bucket = #one | #two

type result = {moves: i32, goal_bucket: bucket, other_bucket: i32}

def gcd (a: i32) (b: i32): i32 =
  (.0) <| loop (a, b) while b != 0 do (b, a % b)

-- Measures the goal when the starting bucket holds `start` litres and the
-- other bucket holds `other` litres.
-- Returns the number of moves, whether the goal ends up in the starting
-- bucket, and the litres left in the bucket that does not hold the goal.
--
-- Once the starting bucket has been filled there is never a choice to make:
-- every alternative either undoes the previous move or leaves the starting
-- bucket empty and the other one full.
-- The one exception is to fill the other bucket straight away, which is only
-- worthwhile when that reaches the goal.
def measure_from (start: i32) (other: i32) (goal: i32): (i32, bool, i32) =
  if goal == start
  then (1, true, 0)
  else if goal == other
  then (2, false, start)
  else let (moves, a, b) =
         loop (moves, a, b) = (1, start, 0)
         while a != goal && b != goal do
           if a == 0 then (moves + 1, start, b)
           else if b == other then (moves + 1, a, 0)
           else let poured = i32.min a (other - b)
                in (moves + 1, a - poured, b + poured)
       in if a == goal then (moves, true, b) else (moves, false, a)

-- Pouring only ever measures multiples of the greatest common divisor.
def measure (bucket_one: i32) (bucket_two: i32) (goal: i32) (start_bucket: bucket): result =
  let possible =
    goal <= i32.max bucket_one bucket_two
    && goal % gcd bucket_one bucket_two == 0
  let (start, other, other_bucket_name: bucket) =
    match start_bucket
    case #one -> (bucket_one, bucket_two, #two)
    case #two -> (bucket_two, bucket_one, #one)
  let (moves, in_start, other_bucket) =
    assert possible (measure_from start other goal)
  in { moves
     , goal_bucket = if in_start then start_bucket else other_bucket_name
     , other_bucket
     }
