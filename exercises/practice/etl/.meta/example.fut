-- `letters` holds one line for each score, listing that score's letters.
-- The result is the lower-case letters in alphabetical order, and their scores.
def transform 't [n] [k] (scores: [n]t) (letters: [k]u8): ([]u8, []t) =
  -- Number every character with the line it is on.
  let line_of_character = scan (+) 0 (map (\c -> i64.bool (c == '\n')) letters)
  -- Send each line number to its letter's place in the alphabet.
  -- A newline is sent out of bounds, which scatter ignores.
  let places = map (\c -> if c == '\n' then -1 else i64.u8 (c - 'A')) letters
  let line_of_letter = scatter (replicate 26 (-1)) places line_of_character
  let (alphabet, lines) =
    zip (map (+ 'a') (map u8.i64 (iota 26))) line_of_letter
    |> filter (\(_, line) -> line >= 0)
    |> unzip
  in (alphabet, map (\line -> scores[line]) lines)
