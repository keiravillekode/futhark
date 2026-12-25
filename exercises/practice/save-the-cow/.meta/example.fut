type status = #ongoing | #win | #lose

type game [n] = {
  word: [n]u8,
  masked_word: [n]u8,
  remaining_failures: i32,
  status: status
}

def new_game [n] (word: [n]u8): game [n] =
  {word, masked_word = replicate n '_', remaining_failures = 9, status = #ongoing}

def is_ongoing (status: status): bool =
  match status
    case #ongoing -> true
    case _ -> false

def guess [n] (g: game [n]) (letter: u8): game [n] =
  let g = assert (is_ongoing g.status) g
  let hidden = map2 (\secret shown -> secret == letter && shown == '_') g.word g.masked_word
  in if or hidden then
    let masked_word = map2 (\h shown -> if h then letter else shown) hidden g.masked_word
    let status = if all (!= '_') masked_word then #win else #ongoing
    in g with masked_word = masked_word with status = status
  else if g.remaining_failures == 0 then
    g with status = #lose
  else
    g with remaining_failures = g.remaining_failures - 1
