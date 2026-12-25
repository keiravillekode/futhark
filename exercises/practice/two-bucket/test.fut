import "two_bucket"

-- Measure using bucket one of size 3 and bucket two of size 5 - start with bucket one
-- ==
-- input  { 3 5 1 "one" }
-- output { 4 "one" 5 }

-- Measure using bucket one of size 3 and bucket two of size 5 - start with bucket two
-- ==
-- input  { 3 5 1 "two" }
-- output { 8 "two" 3 }

-- Measure using bucket one of size 7 and bucket two of size 11 - start with bucket one
-- ==
-- input  { 7 11 2 "one" }
-- output { 14 "one" 11 }

-- Measure using bucket one of size 7 and bucket two of size 11 - start with bucket two
-- ==
-- input  { 7 11 2 "two" }
-- output { 18 "two" 7 }

-- Measure one step using bucket one of size 1 and bucket two of size 3 - start with bucket two
-- ==
-- input  { 1 3 3 "two" }
-- output { 1 "two" 0 }

-- Measure using bucket one of size 2 and bucket two of size 3 - start with bucket one and end with bucket two
-- ==
-- input  { 2 3 3 "one" }
-- output { 2 "two" 2 }

-- Measure using bucket one much bigger than bucket two
-- ==
-- input  { 5 1 2 "one" }
-- output { 6 "one" 1 }

-- Measure using bucket one much smaller than bucket two
-- ==
-- input  { 3 15 9 "one" }
-- output { 6 "two" 0 }

-- Not possible to reach the goal
-- ==
-- input  { 6 15 5 "one" }
-- error: Error*

-- With the same buckets but a different goal, then it is possible
-- ==
-- input  { 6 15 9 "one" }
-- output { 10 "two" 0 }

-- Goal larger than both buckets is impossible
-- ==
-- input  { 5 7 8 "one" }
-- error: Error*

-- the goal is the size of both buckets, so a solution that first checks whether to fill the other bucket takes two moves
-- Measure one step using buckets of the same size
-- ==
-- input  { 4 4 4 "two" }
-- output { 1 "two" 0 }

-- no canonical case starts with bucket two and ends with the goal in bucket one, so this checks that the buckets are handled symmetrically
-- Measure using bucket one of size 3 and bucket two of size 5 - start with bucket two and end with bucket one
-- ==
-- input  { 3 5 3 "two" }
-- output { 2 "one" 5 }

-- there are ten thousand million combinations of levels, too many for a table of every state or a small limit on the number of moves
-- Measure using large buckets
-- ==
-- input  { 99991 100003 50000 "one" }
-- output { 249990 "one" 100003 }

local def decode (name: []u8): bucket =
  if name[0] == 'o' then #one else #two

local def encode (b: bucket): []u8 =
  match b
  case #one -> "one"
  case #two -> "two"

def main (bucket_one: i32) (bucket_two: i32) (goal: i32) (start_bucket: []u8): (i32, []u8, i32) =
  let result = measure bucket_one bucket_two goal (decode start_bucket)
  in (result.moves, encode result.goal_bucket, result.other_bucket)
