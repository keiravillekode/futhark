def is_suit (c: u8): bool =
  c == 'S' || c == 'H' || c == 'D' || c == 'C'

-- The first character of a card gives its rank.
-- The '0' of a ten is skipped, so that every card has one rank character.
def is_rank (c: u8): bool =
  !(is_suit c) && c != '0' && c != ' ' && c != '\n'

def rank (c: u8): i32 =
  match c
  case 'A' -> 14
  case 'K' -> 13
  case 'Q' -> 12
  case 'J' -> 11
  case '1' -> 10
  case _ -> i32.u8 (c - '0')

-- Five different ranks in a row.
def consecutive (ranks: [5]i32): bool =
  i32.maximum ranks - i32.minimum ranks == 4
  && all (\i -> all (\j -> ranks[i] != ranks[j]) (iota i)) (iota 5)

-- A hand with a greater score beats a hand with a lesser score.
-- The score is the category of the hand, followed by up to five base 16
-- digits: the ranks in the hand, in the order in which they are compared.
def score (ranks: [5]i32) (suits: [5]u8): i32 =
  -- An ace is low when that makes a straight.
  let low = map (\r -> if r == 14 then 1 else r) ranks
  let ranks = if consecutive low then low else ranks
  let straight = consecutive ranks
  let flush = all (== suits[0]) suits
  -- How many cards there are of each rank.
  let sizes = hist (+) 0 15 (map i64.i32 ranks) (replicate 5 1i32)
  let largest = i32.maximum sizes
  let groups = i32.sum (map (i32.bool <-< (> 0)) sizes)
  let category: i32 =
    if straight && flush then 8
    else if largest == 4 then 7
    else if largest == 3 && groups == 2 then 6
    else if flush then 5
    else if straight then 4
    else if largest == 3 then 3
    else if largest == 2 && groups == 3 then 2
    else if largest == 2 then 1
    else 0
  -- Larger groups are compared first, then higher ranks.
  let tiebreak =
    loop digits = 0 for size in [4, 3, 2, 1] do
      loop digits for r in 14..13...1 do
        if sizes[r] == size then 16 * digits + i32.i64 r else digits
  in category * 16 ** 5 + tiebreak

def best_hands [n] (hands: [n]u8): []u8 =
  let ranks = hands |> filter is_rank |> map rank
  let suits = filter is_suit hands
  let m = length ranks / 5
  let scores = map2 score (unflatten (ranks :> [m * 5]i32)) (unflatten (suits :> [m * 5]u8))
  let best = i32.maximum scores
  -- Number the hands, to keep the characters of each hand that has the best score.
  let ends = map (\c -> i64.bool (c == '\n')) hands
  let numbers = map2 (-) (scan (+) 0 ends) ends
  in zip hands numbers |> filter (\(_, i) -> scores[i] == best) |> map (.0)
