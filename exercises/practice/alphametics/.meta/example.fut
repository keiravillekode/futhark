def is_letter (c: u8): bool =
  'A' <= c && c <= 'Z'

-- For each letter of the alphabet: whether the puzzle uses it,
-- whether it starts a word of several letters,
-- and its weight, the sum of the place values where it stands,
-- counted as negative to the right of the equals sign.
-- A solution makes the weights times the digits add up to zero.
def analyse [n] (puzzle: [n]u8): ([26]bool, [26]bool, [26]i64) =
  let letter_at i = 0 <= i && i < n && is_letter puzzle[i]
  let word_end =
    map (\i -> if letter_at i then n else i) (iota n)
    |> reverse
    |> scan i64.min n
    |> reverse
  let sign =
    map (== '=') puzzle
    |> scan (||) false
    |> map (\after -> if after then -1 else 1)
  let positions = filter letter_at (iota n)
  let letters = map (\i -> i64.u8 (puzzle[i] - 'A')) positions
  let used = map (const true) positions
  let leading = map (\i -> !letter_at (i - 1) && letter_at (i + 1)) positions
  let weights = map (\i -> sign[i] * 10 ** (word_end[i] - i - 1)) positions
  in ( hist (||) false 26 letters used
     , hist (||) false 26 letters leading
     , hist (+) 0 26 letters weights
     )

-- The i-th way of giving different digits to k letters.
def assignment (k: i64) (i: i64): [k]i64 =
  let (digits, _, _) =
    loop (digits, unused, i) = (replicate k 0, iota 10, i) for j < k do
      let choices = 10 - j
      let digit = unused[i % choices]
      in ( digits with [j] = digit
         , unused with [i % choices] = unused[choices - 1]
         , i / choices
         )
  in digits

def solve (puzzle: []u8): [](u8, i32) =
  let (used, leading, weight) = analyse puzzle
  let [k] (letters: [k]i64) = filter (\letter -> used[letter]) (iota 26)
  let weights = map (\letter -> weight[letter]) letters
  let nonzero = map (\letter -> leading[letter]) letters
  let valid (digits: [k]i64): bool =
    i64.sum (map2 (*) weights digits) == 0
    && and (map2 (\digit must -> digit != 0 || !must) digits nonzero)
  let count = if k > 10 then 0 else i64.product (map (10 -) (iota k))
  let found =
    iota count
    |> map (\i -> if valid (assignment k i) then i else count)
    |> reduce i64.min count
  in if found == count
     then []
     else zip (map (\letter -> 'A' + u8.i64 letter) letters)
              (map i32.i64 (assignment k found))
