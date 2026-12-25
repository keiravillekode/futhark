import "save_the_cow"

-- Initially 9 failures are allowed and no letters are guessed
-- ==
-- input  { "loot" "" }
-- output { "ongoing" "____" 9 }

-- After 10 failures the game is over
-- ==
-- input  { "loot" "abcdefghij" }
-- output { "lose" "____" 0 }

-- Losing with several correct guesses
-- ==
-- input  { "loot" "toabcdefghij" }
-- output { "lose" "_oot" 0 }

-- Feeding a correct letter removes underscores
-- ==
-- input  { "loot" "t" }
-- output { "ongoing" "___t" 9 }

-- Feeding a correct letter twice counts as a failure
-- ==
-- input  { "loot" "tt" }
-- output { "ongoing" "___t" 8 }

-- Guessing a repeated letter reveals all instances
-- ==
-- input  { "loot" "tto" }
-- output { "ongoing" "_oot" 8 }

-- Getting all the letters right makes for a win
-- ==
-- input  { "loot" "ttol" }
-- output { "win" "loot" 8 }

-- Winning on the last guess is still a win
-- ==
-- input  { "loot" "abcdefghitol" }
-- output { "win" "loot" 0 }

-- Guessing after a lose is error
-- ==
-- input  { "loot" "abcdefghijk" }
-- error: Error*

-- Guessing after a win is error
-- ==
-- input  { "loot" "toll" }
-- error: Error*

-- a wrong letter is a failure every time it is guessed, not only the first time
-- Feeding an incorrect letter twice counts as two failures
-- ==
-- input  { "loot" "aa" }
-- output { "ongoing" "____" 7 }

-- a lost game must be checked before looking at the letter, even when the letter would be correct
-- Guessing a correct letter after a lose is error
-- ==
-- input  { "loot" "abcdefghijt" }
-- error: Error*

-- every other word has four letters; this one checks that the word length is not fixed and that letters far apart are revealed together
-- Winning with a longer word
-- ==
-- input  { "spaceship" "spzachie" }
-- output { "win" "spaceship" 8 }

local def name (s: status): []u8 =
  match s
    case #ongoing -> "ongoing"
    case #win     -> "win"
    case #lose    -> "lose"

def main [n] (word: [n]u8) (guesses: []u8): ([]u8, [n]u8, i32) =
  let g = foldl guess (new_game word) guesses
  in (name g.status, g.masked_word, g.remaining_failures)
