type position = {column: i64, row: i64}

type location = {start: position, end: position}

type search_result = #found location | #not_found

-- The (row, column) steps from one letter to the next.
def directions: [8](i64, i64) =
  [(0, 1), (1, 1), (1, 0), (1, -1), (0, -1), (-1, -1), (-1, 0), (-1, 1)]

def search [m] [n] [k] 't (eq: t -> t -> bool) (grid: [m][n]t) (word: [k]t): search_result =
  -- The row and column of the last letter of a word that starts
  -- at the given row and column, and is written in direction d.
  let last (row: i64) (column: i64) (d: i64): (i64, i64) =
    let (down, right) = directions[d]
    in (row + (k - 1) * down, column + (k - 1) * right)
  let matches (row: i64, column: i64, d: i64): bool =
    let (down, right) = directions[d]
    let (last_row, last_column) = last row column d
    in 0 <= last_row && last_row < m && 0 <= last_column && last_column < n
       && all (\i -> grid[row + i * down, column + i * right] `eq` word[i]) (iota k)
  let candidates = flatten_3d (tabulate_3d m n 8 (\row column d -> (row, column, d)))
  let found = filter matches candidates
  in if k == 0 || null found
     then #not_found
     else let (row, column, d) = head found
          let (last_row, last_column) = last row column d
          in #found { start = {column = column + 1, row = row + 1}
                    , end = {column = last_column + 1, row = last_row + 1}
                    }
