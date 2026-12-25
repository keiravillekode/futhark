def to_lower (c: u8): u8 =
  if 'A' <= c && c <= 'Z' then c + ('a' - 'A') else c

def is_alphanumeric (c: u8): bool =
  ('a' <= c && c <= 'z') || ('0' <= c && c <= '9')

def count_words [n] (sentence: [n]u8): ([]u8, []i64) =
  -- With a space at the end, every word is followed by a separator.
  let m = n + 1
  let text = map to_lower sentence ++ " " :> [m]u8
  -- An apostrophe belongs to a word only when it is inside the word.
  let in_word =
    tabulate m (\i ->
                  is_alphanumeric text[i]
                  || (text[i] == '\''
                      && 0 < i
                      && is_alphanumeric text[i - 1]
                      && is_alphanumeric text[i + 1]))
  let is_start = tabulate m (\i -> in_word[i] && (i == 0 || !in_word[i - 1]))
  let is_end = tabulate m (\i -> !in_word[i] && 0 < i && in_word[i - 1])
  -- Word w is text[starts[w]:ends[w]].
  let [k] starts: [k]i64 = filter (\i -> is_start[i]) (iota m)
  let ends = filter (\i -> is_end[i]) (iota m) :> [k]i64
  let same (v: i64) (w: i64): bool =
    let size = ends[v] - starts[v]
    in size == ends[w] - starts[w]
       && all (\j -> text[starts[v] + j] == text[starts[w] + j]) (iota size)
  -- The first word that is the same as word w.
  let first =
    tabulate k (\w -> reduce i64.min w (map (\v -> if same v w then v else w) (iota k)))
  let counts = hist (+) 0 k first (replicate k 1)
  let is_new = map2 (==) first (iota k)
  -- The number of the word that each character belongs to or follows.
  let word = map (\starts_before -> starts_before - 1) (scan (+) 0 (map i64.bool is_start))
  -- Keep each new word, and turn the separator after it into a newline.
  let kept = filter (\i -> (in_word[i] || is_end[i]) && is_new[word[i]]) (iota m)
  let words = map (\i -> if in_word[i] then text[i] else '\n') kept
  in (words, map (\w -> counts[w]) (filter (\w -> is_new[w]) (iota k)))
