import "bowling"

-- should be able to score a game with all zeros
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 0 }

-- should be able to score a game with no strikes or spares
-- ==
-- input  { [3, 6, 3, 6, 3, 6, 3, 6, 3, 6, 3, 6, 3, 6, 3, 6, 3, 6, 3, 6] }
-- output { 90 }

-- a spare followed by zeros is worth ten points
-- ==
-- input  { [6, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 10 }

-- points scored in the roll after a spare are counted twice
-- ==
-- input  { [6, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 16 }

-- consecutive spares each get a one roll bonus
-- ==
-- input  { [5, 5, 3, 7, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 31 }

-- a spare in the last frame gets a one roll bonus that is counted once
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 3, 7] }
-- output { 17 }

-- a strike earns ten points in a frame with a single roll
-- ==
-- input  { [10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 10 }

-- points scored in the two rolls after a strike are counted twice as a bonus
-- ==
-- input  { [10, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 26 }

-- consecutive strikes each get the two roll bonus
-- ==
-- input  { [10, 10, 10, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 81 }

-- a strike in the last frame gets a two roll bonus that is counted once
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 7, 1] }
-- output { 18 }

-- rolling a spare with the two roll bonus does not get a bonus roll
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 7, 3] }
-- output { 20 }

-- strikes with the two roll bonus do not get bonus rolls
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 10, 10] }
-- output { 30 }

-- last two strikes followed by only last bonus with non strike points
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 10, 0, 1] }
-- output { 31 }

-- a strike with the one roll bonus after a spare in the last frame does not get a bonus
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 3, 10] }
-- output { 20 }

-- all strikes is a perfect game
-- ==
-- input  { [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10] }
-- output { 300 }

-- rolls cannot score negative points
-- ==
-- input  { [-1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- error: Error*

-- a roll cannot score more than 10 points
-- ==
-- input  { [11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- error: Error*

-- two rolls in a frame cannot score more than 10 points
-- ==
-- input  { [5, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- error: Error*

-- bonus roll after a strike in the last frame cannot score more than 10 points
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 11, 0] }
-- error: Error*

-- two bonus rolls after a strike in the last frame cannot score more than 10 points
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 5, 6] }
-- error: Error*

-- two bonus rolls after a strike in the last frame can score more than 10 points if one is a strike
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 10, 6] }
-- output { 26 }

-- the second bonus roll after a strike in the last frame cannot be a strike if the first one is not a strike
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 6, 10] }
-- error: Error*

-- second bonus roll after a strike in the last frame cannot score more than 10 points
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 10, 11] }
-- error: Error*

-- an unstarted game cannot be scored
-- ==
-- input  { empty([0]i32) }
-- error: Error*

-- an incomplete game cannot be scored
-- ==
-- input  { [0, 0] }
-- error: Error*

-- cannot roll if game already has ten frames
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- error: Error*

-- bonus rolls for a strike in the last frame must be rolled before score can be calculated
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10] }
-- error: Error*

-- both bonus rolls for a strike in the last frame must be rolled before score can be calculated
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 10] }
-- error: Error*

-- bonus roll for a spare in the last frame must be rolled before score can be calculated
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 3] }
-- error: Error*

-- cannot roll after bonus roll for spare
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 3, 2, 2] }
-- error: Error*

-- cannot roll after bonus rolls for strike
-- ==
-- input  { [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 3, 2, 2] }
-- error: Error*

-- strikes and spares depend on where a frame starts, so they cannot be found by looking at each roll on its own
-- ten pins with the second roll of a frame is a spare, not a strike
-- ==
-- input  { [0, 10, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 23 }

-- only rolls in the same frame are limited to ten pins, which a check of every pair of neighbouring rolls gets wrong
-- the last roll of a frame and the first roll of the next can score more than 10 points
-- ==
-- input  { [0, 6, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
-- output { 13 }

def main (rolls: []i32): i32 =
  score rolls
