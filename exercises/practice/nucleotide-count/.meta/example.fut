-- Count how often each symbol of the alphabet occurs in the sequence.
-- The counts are in the order of the alphabet.
-- A symbol that is not in the alphabet is an error.
def tally 't [k] [n] (eq: t -> t -> bool) (alphabet: [k]t) (sequence: [n]t): [k]i64 =
  -- The position of a symbol in the alphabet, or -1 if it is not there.
  let position (symbol: t): i64 =
    reduce i64.max (-1) (map2 (\i a -> if eq a symbol then i else -1) (iota k) alphabet)
  let positions = map position sequence
  in assert (all (>= 0) positions) (hist (+) 0 k positions (replicate n 1))

def nucleotide_counts (strand: []u8): [4]i64 =
  tally (==) "ACGT" strand
