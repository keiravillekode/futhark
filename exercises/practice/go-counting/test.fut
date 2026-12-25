import "go_counting"

-- Black corner territory on 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 0 1 }
-- output { "BLACK" [[0, 0], [0, 1], [1, 0]] }

-- White center territory on 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 2 3 }
-- output { "WHITE" [[2, 3]] }

-- Open corner territory on 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 1 4 }
-- output { "NONE" [[0, 3], [0, 4], [1, 4]] }

-- A stone and not a territory on 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 1 1 }
-- output { "NONE" empty([0][2]i32) }

-- Invalid because X is too low for 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] -1 1 }
-- error: Error*

-- Invalid because X is too high for 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 5 1 }
-- error: Error*

-- Invalid because Y is too low for 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 1 -1 }
-- error: Error*

-- Invalid because Y is too high for 5x5 board
-- ==
-- entry: test_territory
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] 1 5 }
-- error: Error*

-- One territory is the whole board
-- ==
-- entry: test_territories
-- input  { [" "] }
-- output { empty([0][2]i32) empty([0][2]i32) [[0, 0]] }

-- Two territory rectangular board
-- ==
-- entry: test_territories
-- input  { [" BW ", " BW "] }
-- output { [[0, 0], [0, 1]] [[3, 0], [3, 1]] empty([0][2]i32) }

-- Two region rectangular board
-- ==
-- entry: test_territories
-- input  { [" B "] }
-- output { [[0, 0], [2, 0]] empty([0][2]i32) empty([0][2]i32) }

-- the board is wider than it is tall, so x and y must not be swapped when indexing
-- Territory on a rectangular board
-- ==
-- entry: test_territory
-- input  { [" BW ", " BW "] 3 1 }
-- output { "WHITE" [[3, 0], [3, 1]] }

-- the territory winds left and upwards as well as right and downwards, which defeats a single sweep over the board, and its only white stone is far from the starting point
-- Winding territory
-- ==
-- entry: test_territory
-- input  { ["     ", "BBBB ", "     ", " BBBB", "    W"] 0 0 }
-- output { "NONE" [[0, 0], [0, 2], [0, 3], [0, 4], [1, 0], [1, 2], [1, 4], [2, 0], [2, 2], [2, 4], [3, 0], [3, 2], [3, 4], [4, 0], [4, 1], [4, 2]] }

-- several regions of each kind on one board: the owner of one region must not leak into another
-- Territories of every kind on 5x5 board
-- ==
-- entry: test_territories
-- input  { ["  B  ", " B B ", "B W B", " W W ", "  W  "] }
-- output { [[0, 0], [0, 1], [1, 0], [3, 0], [4, 0], [4, 1]] [[2, 3]] [[0, 3], [0, 4], [1, 2], [1, 4], [2, 1], [3, 2], [3, 4], [4, 3], [4, 4]] }

local def name (o: owner): []u8 =
  match o
    case #black -> "BLACK"
    case #white -> "WHITE"
    case #none  -> "NONE"

-- The [x, y] coordinates of the marked intersections, in ascending order.
local def coordinates [m] [n] (marked: [m][n]bool): [][2]i32 =
  tabulate_2d n m (\x y -> (x, y))
  |> flatten
  |> filter (\(x, y) -> marked[y, x])
  |> map (\(x, y) -> [i32.i64 x, i32.i64 y])

entry test_territory (board: [][]u8) (x: i32) (y: i32): ([]u8, [][2]i32) =
  let (owner, marked) = territory board (i64.i32 x) (i64.i32 y)
  in (name owner, coordinates marked)

entry test_territories (board: [][]u8): ([][2]i32, [][2]i32, [][2]i32) =
  let result = territories board
  in (coordinates result.black, coordinates result.white, coordinates result.none)
