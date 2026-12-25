import "word_search"

-- Should accept an initial game grid and a target search word
-- ==
-- entry: test_search
-- input  { ["jefblpepre"] "clojure" }
-- output { [0, 0, 0, 0] }

-- Should locate one word written left to right
-- ==
-- entry: test_search
-- input  { ["clojurermt"] "clojure" }
-- output { [1, 1, 7, 1] }

-- Should locate the same word written left to right in a different position
-- ==
-- entry: test_search
-- input  { ["mtclojurer"] "clojure" }
-- output { [3, 1, 9, 1] }

-- Should locate a different left to right word
-- ==
-- entry: test_search
-- input  { ["coffeelplx"] "coffee" }
-- output { [1, 1, 6, 1] }

-- Should locate that different left to right word in a different position
-- ==
-- entry: test_search
-- input  { ["xcoffeezlp"] "coffee" }
-- output { [2, 1, 7, 1] }

-- Should locate a left to right word in two line grid
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "tclojurerm"] "clojure" }
-- output { [2, 2, 8, 2] }

-- Should locate a left to right word in three line grid
-- ==
-- entry: test_search
-- input  { ["camdcimgtc", "jefblpepre", "clojurermt"] "clojure" }
-- output { [1, 3, 7, 3] }

-- Should locate a left to right word in ten line grid
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "clojure" }
-- output { [1, 10, 7, 10] }

-- Should locate that left to right word in a different position in a ten line grid
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "clojurermt", "jalaycalmp"] "clojure" }
-- output { [1, 9, 7, 9] }

-- Should locate a different left to right word in a ten line grid
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "fortranftw", "alxhpburyi", "clojurermt", "jalaycalmp"] "fortran" }
-- output { [1, 7, 7, 7] }

-- Should locate multiple words: fortran
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "fortranftw", "alxhpburyi", "jalaycalmp", "clojurermt"] "fortran" }
-- output { [1, 7, 7, 7] }

-- Should locate multiple words: clojure
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "fortranftw", "alxhpburyi", "jalaycalmp", "clojurermt"] "clojure" }
-- output { [1, 10, 7, 10] }

-- Should locate a single word written right to left
-- ==
-- entry: test_search
-- input  { ["rixilelhrs"] "elixir" }
-- output { [6, 1, 1, 1] }

-- Should locate multiple words written in different horizontal directions
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "elixir" }
-- output { [6, 5, 1, 5] }

-- Should locate words written top to bottom
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "ecmascript" }
-- output { [10, 1, 10, 10] }

-- Should locate words written bottom to top
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "rust" }
-- output { [9, 5, 9, 2] }

-- Should locate words written top left to bottom right
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "java" }
-- output { [1, 1, 4, 4] }

-- Should locate words written bottom right to top left
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "lua" }
-- output { [8, 9, 6, 7] }

-- Should locate words written bottom left to top right
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "lisp" }
-- output { [3, 6, 6, 3] }

-- Should locate words written top right to bottom left
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "ruby" }
-- output { [8, 6, 5, 9] }

-- Should fail to locate a word that is not in the puzzle
-- ==
-- entry: test_search
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "haskell" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: aef
-- ==
-- entry: test_search
-- input  { ["abc", "def"] "aef" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: ced
-- ==
-- entry: test_search
-- input  { ["abc", "def"] "ced" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: abf
-- ==
-- entry: test_search
-- input  { ["abc", "def"] "abf" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: cbd
-- ==
-- entry: test_search
-- input  { ["abc", "def"] "cbd" }
-- output { [0, 0, 0, 0] }

-- Should not concatenate different lines to find a horizontal word
-- ==
-- entry: test_search
-- input  { ["abceli", "xirdfg"] "elixir" }
-- output { [0, 0, 0, 0] }

-- Should not wrap around horizontally to find a word
-- ==
-- entry: test_search
-- input  { ["silabcdefp"] "lisp" }
-- output { [0, 0, 0, 0] }

-- Should not wrap around vertically to find a word
-- ==
-- entry: test_search
-- input  { ["s", "u", "r", "a", "b", "c", "t"] "rust" }
-- output { [0, 0, 0, 0] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a left to right word that fills the last row
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "stuvwx" }
-- output { [1, 4, 6, 4] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a right to left word that fills the first row
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "fedcba" }
-- output { [6, 1, 1, 1] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a top to bottom word that fills the first column
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "agms" }
-- output { [1, 1, 1, 4] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a bottom to top word that fills the last column
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "xrlf" }
-- output { [6, 4, 6, 1] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a top left to bottom right word from corner to border
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "ahov" }
-- output { [1, 1, 4, 4] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a bottom right to top left word from corner to border
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "xqjc" }
-- output { [6, 4, 3, 1] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a bottom left to top right word from corner to border
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "snid" }
-- output { [1, 4, 4, 1] }

-- the word touches the border of a grid that is not square, to catch a wrong bound in this direction
-- Should locate a top right to bottom left word from corner to border
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "fkpu" }
-- output { [6, 1, 3, 4] }

-- the letters are evenly spaced when the rows are joined end to end, which catches a search of the flattened grid
-- Should not wrap around diagonally to find a word
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "els" }
-- output { [0, 0, 0, 0] }

-- the whole last row matches, then the word runs off the grid, which catches a missing bounds check
-- Should not locate a word that continues beyond the grid
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "stuvwxy" }
-- output { [0, 0, 0, 0] }

-- a word of one letter starts and ends in the same place, whatever the direction
-- Should locate a word of a single letter
-- ==
-- entry: test_search
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "p" }
-- output { [4, 3, 4, 3] }

-- the equality function is used to compare letters, here ignoring case
-- Should locate a word using the given equality
-- ==
-- entry: test_search_ignoring_case
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "SnId" }
-- output { [1, 4, 4, 1] }

-- search is generic: the grid need not hold letters
-- Should locate a word of numbers
-- ==
-- entry: test_search_numbers
-- input  { [[1, 2, 3], [4, 5, 6]] [6, 2] }
-- output { [3, 2, 2, 1] }

-- search is generic: the grid need not hold letters
-- Should fail to locate a word of numbers
-- ==
-- entry: test_search_numbers
-- input  { [[1, 2, 3], [4, 5, 6]] [1, 5, 3] }
-- output { [0, 0, 0, 0] }

-- The start column, start row, end column and end row.
-- These are all zero when the word is not found.
local def encode (result: search_result): [4]i32 =
  match result
    case #found {start, end} ->
      map i32.i64 [start.column, start.row, end.column, end.row]
    case #not_found -> [0, 0, 0, 0]

local def lower (c: u8): u8 =
  if 'A' <= c && c <= 'Z' then c + ('a' - 'A') else c

entry test_search (grid: [][]u8) (word: []u8): [4]i32 =
  encode (search (==) grid word)

entry test_search_ignoring_case (grid: [][]u8) (word: []u8): [4]i32 =
  encode (search (\a b -> lower a == lower b) grid word)

entry test_search_numbers (grid: [][]i32) (word: []i32): [4]i32 =
  encode (search (==) grid word)
