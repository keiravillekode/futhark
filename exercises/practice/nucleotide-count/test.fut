import "nucleotide_count"

-- empty strand
-- ==
-- entry: test_nucleotide_counts
-- input  { empty([0]u8) }
-- output { [0i64, 0i64, 0i64, 0i64] }

-- can count one nucleotide in single-character input
-- ==
-- entry: test_nucleotide_counts
-- input  { "G" }
-- output { [0i64, 0i64, 1i64, 0i64] }

-- strand with repeated nucleotide
-- ==
-- entry: test_nucleotide_counts
-- input  { "GGGGGGG" }
-- output { [0i64, 0i64, 7i64, 0i64] }

-- strand with multiple nucleotides
-- ==
-- entry: test_nucleotide_counts
-- input  { "AGCTTTTCATTCTGACTGCAACGGGCAATATGTCTCTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC" }
-- output { [20i64, 12i64, 17i64, 21i64] }

-- strand with invalid nucleotides
-- ==
-- entry: test_nucleotide_counts
-- input  { "AGXXACT" }
-- error: Error*

-- the only invalid nucleotide is the last one, and lies between valid ones in ASCII
-- strand ending with an invalid nucleotide
-- ==
-- entry: test_nucleotide_counts
-- input  { "ACGTB" }
-- error: Error*

-- nucleotides are upper case
-- strand with lower case letters
-- ==
-- entry: test_nucleotide_counts
-- input  { "acgt" }
-- error: Error*

-- counts follow the order of the alphabet, which need not be sorted
-- tally with an unsorted alphabet
-- ==
-- entry: test_tally_u8
-- input  { "TGCA" "GATTACA" }
-- output { [2i64, 1i64, 1i64, 3i64] }

-- the number of counts is the size of the alphabet
-- tally with an empty alphabet
-- ==
-- entry: test_tally_u8
-- input  { empty([0]u8) empty([0]u8) }
-- output { empty([0]i64) }

-- generic: the symbols are integers, which are negative or too big to be used as indices
-- tally of integers
-- ==
-- entry: test_tally_i32
-- input  { [1000000, -7, 0] [-7, 0, -7, 1000000, -7, 0] }
-- output { [1i64, 3i64, 2i64] }

-- generic: an integer that is not in the alphabet
-- tally of integers with an invalid symbol
-- ==
-- entry: test_tally_i32
-- input  { [1, 2, 3] [1, 2, 3, 4] }
-- error: Error*

-- generic: the symbols are booleans
-- tally of booleans
-- ==
-- entry: test_tally_bool
-- input  { [true, false] [false, false, true, false] }
-- output { [1i64, 3i64] }

-- generic: the given equality decides which symbols are the same, here those with the same parity
-- tally with a custom equality
-- ==
-- entry: test_tally_same_parity
-- input  { [0, 1] [7, 10, -3, 5, 22] }
-- output { [2i64, 3i64] }

-- generic: the symbols are arrays, which have no built-in equality
-- tally of pairs
-- ==
-- entry: test_tally_pairs
-- input  { [[0, 0], [0, 1], [1, 0]] [[1, 0], [0, 1], [1, 0], [1, 0]] }
-- output { [0i64, 1i64, 3i64] }

entry test_nucleotide_counts (strand: []u8): [4]i64 =
  nucleotide_counts strand

entry test_tally_u8 [k] (alphabet: [k]u8) (sequence: []u8): [k]i64 =
  tally (==) alphabet sequence

entry test_tally_i32 [k] (alphabet: [k]i32) (sequence: []i32): [k]i64 =
  tally (==) alphabet sequence

entry test_tally_bool [k] (alphabet: [k]bool) (sequence: []bool): [k]i64 =
  tally (==) alphabet sequence

entry test_tally_same_parity [k] (alphabet: [k]i32) (sequence: []i32): [k]i64 =
  tally (\a b -> (a - b) % 2 == 0) alphabet sequence

entry test_tally_pairs [k] (alphabet: [k][2]i32) (sequence: [][2]i32): [k]i64 =
  tally (\a b -> a[0] == b[0] && a[1] == b[1]) alphabet sequence
