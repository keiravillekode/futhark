def frames: i32 = 10

def pins: i32 = 10

-- Scores a complete game, given every roll in the order it was thrown.
-- Each frame is scored from the roll at which it starts.
-- The last frame also uses up its fill balls, so a game is complete exactly
-- when the frames account for all the rolls.
def score [n] (rolls: [n]i32): i32 =
  -- The pins knocked down by a roll, which must have been thrown.
  let roll (i: i64): i32 =
    assert (i < n && 0 <= rolls[i] && rolls[i] <= pins) rolls[i]
  let (total, used) =
    loop (total, i) = (0, 0)
    for frame < frames do
      let last = frame == frames - 1
      let (first, second) = (roll i, roll (i + 1))
      in if first == pins
         then -- A strike: the bonus is the next two rolls, which share a rack
              -- of pins unless the first of them is a strike too.
              let third = roll (i + 2)
              let bonus = assert (second == pins || second + third <= pins) (second + third)
              in (total + pins + bonus, i + if last then 3 else 1)
         else let knocked = assert (first + second <= pins) (first + second)
              in if knocked == pins
                 then -- A spare: the bonus is the next roll.
                      (total + pins + roll (i + 2), i + if last then 3 else 2)
                 else (total + knocked, i + 2)
  in assert (used == n) total
