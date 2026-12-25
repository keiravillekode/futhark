-- The position of a letter in the alphabet, or -1 for any other character.
def letter_index (c: u8): i64 =
  if 'a' <= c && c <= 'z' then i64.u8 (c - 'a')
  else if 'A' <= c && c <= 'Z' then i64.u8 (c - 'A')
  else -1

-- `hist` adds up the ones in parallel, and ignores indices that are out of bounds.
def calculate_frequencies [m] [n] (texts: [m][n]u8): [26]i64 =
  let indices = map letter_index (flatten texts)
  in hist (+) 0 26 indices (map (const 1) indices)
