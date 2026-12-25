def lower (c: u8): u8 =
  if 'A' <= c && c <= 'Z' then c - 'A' + 'a' else c

-- How often each byte occurs in each row.
-- rows[i] is the row that bytes[i] belongs to, or -1 to leave it out.
def frequencies [n] (count: i64) (rows: [n]i64) (bytes: [n]u8): [count][256]i32 =
  let bins = map2 (\row byte -> if row < 0 then -1 else 256 * row + i64.u8 byte) rows bytes
  in unflatten (hist (+) 0 (count * 256) bins (replicate n 1))

def find_anagrams [m] [n] (subject: [m]u8) (candidates: [n]u8): []u8 =
  let subject = map lower subject
  let letters = map lower candidates
  let ends = map (== '\n') candidates
  let count = i64.sum (map i64.bool ends)
  -- The candidate that each byte belongs to, including the newline at its end.
  let rows = map2 (\end total -> total - i64.bool end) ends (scan (+) 0 (map i64.bool ends))
  -- Where each candidate starts, and the position of each byte in its candidate.
  let starts =
    scatter (replicate count 0)
            (map2 (\end row -> if end then row + 1 else -1) ends rows)
            (map (+ 1) (iota n))
  let columns = map2 (\row i -> i - starts[row]) rows (iota n)
  let wanted = (frequencies 1 (replicate m 0) subject)[0]
  let same_letters =
    map (\found -> and (map2 (==) found wanted))
        (frequencies count (map2 (\end row -> if end then -1 else row) ends rows) letters)
  -- With the same letters, a candidate is the subject unless some position differs.
  let different_word =
    hist (||) false count rows
         (map3 (\end column letter -> !end && (column >= m || letter != subject[column]))
               ends columns letters)
  let is_anagram = map2 (&&) same_letters different_word
  in map (.1) (filter (\(row, _) -> is_anagram[row]) (zip rows candidates))
