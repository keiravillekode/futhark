import "palindrome_products"

-- find the smallest palindrome from single digit factors
-- ==
-- entry: test_smallest
-- input  { 1i64 9i64 }
-- output { 1i64 [[1i64, 1i64]] }

-- find the largest palindrome from single digit factors
-- ==
-- entry: test_largest
-- input  { 1i64 9i64 }
-- output { 9i64 [[1i64, 9i64], [3i64, 3i64]] }

-- find the smallest palindrome from double digit factors
-- ==
-- entry: test_smallest
-- input  { 10i64 99i64 }
-- output { 121i64 [[11i64, 11i64]] }

-- find the largest palindrome from double digit factors
-- ==
-- entry: test_largest
-- input  { 10i64 99i64 }
-- output { 9009i64 [[91i64, 99i64]] }

-- find the smallest palindrome from triple digit factors
-- ==
-- entry: test_smallest
-- input  { 100i64 999i64 }
-- output { 10201i64 [[101i64, 101i64]] }

-- find the largest palindrome from triple digit factors
-- ==
-- entry: test_largest
-- input  { 100i64 999i64 }
-- output { 906609i64 [[913i64, 993i64]] }

-- find the smallest palindrome from four digit factors
-- ==
-- entry: test_smallest
-- input  { 1000i64 9999i64 }
-- output { 1002001i64 [[1001i64, 1001i64]] }

-- find the largest palindrome from four digit factors
-- ==
-- entry: test_largest
-- input  { 1000i64 9999i64 }
-- output { 99000099i64 [[9901i64, 9999i64]] }

-- empty result for smallest if no palindrome in the range
-- ==
-- entry: test_smallest
-- input  { 1002i64 1003i64 }
-- output { 0i64 empty([0][2]i64) }

-- empty result for largest if no palindrome in the range
-- ==
-- entry: test_largest
-- input  { 15i64 15i64 }
-- output { 0i64 empty([0][2]i64) }

-- error result for smallest if min is more than max
-- ==
-- entry: test_smallest
-- input  { 10000i64 1i64 }
-- error: Error*

-- error result for largest if min is more than max
-- ==
-- entry: test_largest
-- input  { 2i64 1i64 }
-- error: Error*

-- smallest product does not use the smallest factor
-- ==
-- entry: test_smallest
-- input  { 3215i64 4000i64 }
-- output { 10988901i64 [[3297i64, 3333i64]] }

-- two pairs share the smallest product; no other smallest case has more than one pair
-- find the smallest palindrome with two pairs of factors
-- ==
-- entry: test_smallest
-- input  { 12i64 600i64 }
-- output { 252i64 [[12i64, 21i64], [14i64, 18i64]] }

-- the products of five digit factors do not fit in 32 bits
-- find the smallest palindrome from five digit factors
-- ==
-- entry: test_smallest
-- input  { 99000i64 99999i64 }
-- output { 9827337289i64 [[99013i64, 99253i64]] }

-- the products of five digit factors do not fit in 32 bits
-- find the largest palindrome from five digit factors
-- ==
-- entry: test_largest
-- input  { 99000i64 99999i64 }
-- output { 9966006699i64 [[99681i64, 99979i64]] }

entry test_smallest (min: i64) (max: i64): (i64, [][2]i64) =
  smallest min max

entry test_largest (min: i64) (max: i64): (i64, [][2]i64) =
  largest min max
