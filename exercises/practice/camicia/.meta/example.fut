type status = #finished | #loop

type result = {status: status, cards: i64, tricks: i64}

-- The number of cards that the opponent must pay: 0 for a number card.
def penalty (card: u8): i64 =
  match card
  case 'J' -> 1
  case 'Q' -> 2
  case 'K' -> 3
  case 'A' -> 4
  case _ -> 0

-- Plays one round between a deck that leads and a deck that follows.
-- Returns the number of cards each deck played, the pile in the order it
-- was played, and whether the leading deck collects the pile.
def play_round [n] [m] (lead: [n]i64) (follow: [m]i64): (i64, i64, []i64, bool) =
  let (i, j, pile, lead_collects, _, _) =
    loop (i, j, pile, lead_to_play, debt, collected) =
           (0, 0, replicate (n + m) 0, true, 0, false)
    while !collected do
      let exhausted = if lead_to_play then i == n else j == m
      in if exhausted
         then (i, j, pile, !lead_to_play, debt, true)
         else let card = if lead_to_play then lead[i] else follow[j]
              let pile = pile with [i + j] = card
              let (i, j) = if lead_to_play then (i + 1, j) else (i, j + 1)
              in if card > 0 then (i, j, pile, !lead_to_play, card, false)
                 else if debt == 0 then (i, j, pile, !lead_to_play, 0, false)
                 else if debt == 1 then (i, j, pile, !lead_to_play, 0, true)
                 else (i, j, pile, lead_to_play, debt - 1, false)
  in (i, j, take (i + j) pile, lead_collects)

-- Between rounds every card is in a deck, so both decks fit in one array of
-- constant size: the deck that leads the next round comes first and holds
-- `split` cards.
-- Cards are stored as their penalties, which makes all number cards alike.
-- The game loops when the decks and the player to lead have been seen before.
def simulate_game [n] [m] (player_a: [n]u8) (player_b: [m]u8): result =
  let (_, _, _, _, cards, tricks, finished) =
    loop (decks: [n + m]i64, split, a_leads, seen, cards, tricks, finished) =
           (map penalty (player_a ++ player_b), n, true, [], 0, 0, false)
    while !finished && !(any (== (decks, split, a_leads)) seen) do
      let (lead, follow) = (take split decks, drop split decks)
      let (i, j, pile, lead_collects) = play_round lead follow
      let (winner: []i64, loser: []i64) =
        if lead_collects
        then (drop i lead ++ pile, drop j follow)
        else (drop j follow ++ pile, drop i lead)
      in ( winner ++ loser :> [n + m]i64
         , length winner
         , a_leads == lead_collects
         , seen ++ [(decks, split, a_leads)]
         , cards + i + j
         , tricks + i64.bool (i + j > 0)
         , null loser
         )
  in {status = if finished then #finished else #loop, cards, tricks}
