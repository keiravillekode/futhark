import "etl"

-- single letter
-- ==
-- input  { [1] "A\n" }
-- output { "a" [1] }

-- single score with multiple letters
-- ==
-- input  { [1] "AEIOU\n" }
-- output { "aeiou" [1, 1, 1, 1, 1] }

-- multiple scores with multiple letters
-- ==
-- input  { [1, 2] "AE\nDG\n" }
-- output { "adeg" [1, 2, 1, 2] }

-- multiple scores with differing numbers of letters
-- ==
-- input  { [1, 2, 3, 4, 5, 8, 10] "AEIOULNRST\nDG\nBCMP\nFHVWY\nK\nJX\nQZ\n" }
-- output { "abcdefghijklmnopqrstuvwxyz" [1, 3, 3, 2, 1, 4, 2, 4, 1, 8, 5, 1, 3, 1, 1, 3, 10, 1, 1, 1, 1, 4, 4, 8, 4, 10] }

-- no scores at all: catches solutions that use the first score as a placeholder
-- empty legacy data
-- ==
-- input  { empty([0]i32) empty([0]u8) }
-- output { empty([0]u8) empty([0]i32) }

-- an empty line still belongs to a score: catches line numbering that skips empty lines
-- score without letters
-- ==
-- input  { [1, 2, 3] "B\n\nAC\n" }
-- output { "abc" [3, 1, 3] }

-- transform is generic: the scores need not be integers, nor in increasing order
-- fractional scores
-- ==
-- entry: transform_f64
-- input  { [2.5f64, 0.25f64, 1.5f64] "QZ\nE\nK\n" }
-- output { "ekqz" [0.25f64, 1.5f64, 2.5f64, 2.5f64] }

-- transform is generic: the scores need not be numbers
-- boolean scores
-- ==
-- entry: transform_bool
-- input  { [true, false] "UEA\nTB\n" }
-- output { "abetu" [true, false, true, false, true] }

def main (scores: []i32) (letters: []u8): ([]u8, []i32) =
  transform scores letters

entry transform_f64 (scores: []f64) (letters: []u8): ([]u8, []f64) =
  transform scores letters

entry transform_bool (scores: []bool) (letters: []u8): ([]u8, []bool) =
  transform scores letters
