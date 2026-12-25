type owner = #black | #white | #none

type territories [m] [n] = {black: [m][n]bool, white: [m][n]bool, none: [m][n]bool}

-- The label of an intersection that holds a stone.
def stone: i64 = i64.highest

-- The values above, below, left and right of an intersection.
-- Neighbours that would be off the grid are given the value `outside`.
def neighbours [m] [n] 't (grid: [m][n]t) (outside: t) (i: i64) (j: i64): [4]t =
  map (\(di, dj) ->
         let (i, j) = (i + di, j + dj)
         in if 0 <= i && i < m && 0 <= j && j < n then grid[i, j] else outside)
      [(-1, 0), (1, 0), (0, -1), (0, 1)]

-- Label every empty intersection with the smallest flat index in its region.
-- Each step, every intersection takes the smallest label among its neighbours,
-- until nothing changes.
def regions [m] [n] (board: [m][n]u8): [m][n]i64 =
  let initial = tabulate_2d m n (\i j -> if board[i, j] == ' ' then i * n + j else stone)
  let step (labels: [m][n]i64): [m][n]i64 =
    tabulate_2d m n (\i j ->
                       if labels[i, j] == stone
                       then stone
                       else reduce i64.min labels[i, j] (neighbours labels stone i j))
  let (labels, _) =
    loop (labels, changed) = (initial, true)
    while changed do
      let next = step labels
      in (next, flatten next != flatten labels)
  in labels

-- The region labels, and the owner of each region, indexed by label.
def survey [m] [n] (board: [m][n]u8): ([m][n]i64, [m * n]owner) =
  let labels = regions board
  let touches (colour: u8): [m * n]bool =
    tabulate_2d m n (\i j -> any (== colour) (neighbours board ' ' i j))
    |> flatten
    |> hist (||) false (m * n) (flatten labels)
  let owners =
    map2 (\black white ->
            if black && !white then #black
            else if white && !black then #white
            else #none)
         (touches 'B')
         (touches 'W')
  in (labels, owners)

def territory [m] [n] (board: [m][n]u8) (x: i64) (y: i64): (owner, [m][n]bool) =
  assert (0 <= x && x < n && 0 <= y && y < m)
         (let (labels, owners) = survey board
          let label = labels[y, x]
          in if label == stone
             then (#none, replicate m (replicate n false))
             else (owners[label], map (map (== label)) labels))

def territories [m] [n] (board: [m][n]u8): territories [m] [n] =
  let (labels, owners) = survey board
  let owned (by: owner): [m][n]bool =
    map (map (\label -> label != stone && owners[label] == by)) labels
  in {black = owned #black, white = owned #white, none = owned #none}
