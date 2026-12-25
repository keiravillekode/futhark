-- Team names are padded with spaces to the width of the first column,
-- so that they all have the same type.
def width: i64 = 30

type name = [width]u8

type record = {won: i32, drawn: i32, lost: i32}

def none: record = {won = 0, drawn = 0, lost = 0}

def win: record = none with won = 1

def draw: record = none with drawn = 1

def loss: record = none with lost = 1

def add (a: record) (b: record): record =
  {won = a.won + b.won, drawn = a.drawn + b.drawn, lost = a.lost + b.lost}

def points (r: record): i32 =
  3 * r.won + r.drawn

def pad [n] (text: [n]u8): name =
  tabulate width (\i -> if i < n then text[i] else ' ')

def same (a: name) (b: name): bool =
  and (map2 (==) a b)

-- Alphabetical order: the first letter that differs decides.
def precedes (a: name) (b: name): bool =
  let i = loop i = 0 while i < width && a[i] == b[i] do i + 1
  in i < width && a[i] < b[i]

-- Each match gives a record to the first team and to the second team.
def parse [n] (rows: [n]u8): [](name, record) =
  let field (from: i64): (name, i64) =
    let to = loop i = from while rows[i] != ';' do i + 1
    in (pad rows[from:to], to + 1)
  let match_at (start: i64): [2](name, record) =
    let (first, next) = field start
    let (second, next) = field next
    in if rows[next] == 'w' then [(first, win), (second, loss)]
       else if rows[next] == 'l' then [(first, loss), (second, win)]
       else [(first, draw), (second, draw)]
  let starts = filter (\i -> i == 0 || rows[i - 1] == '\n') (iota n)
  in flatten (map match_at starts)

-- One total per team, with the teams in order of first appearance.
def totals [m] (results: [m](name, record)): [](name, record) =
  let (names, _) = unzip results
  let is_new (i: i64): bool = all (\j -> !(same names[j] names[i])) (iota i)
  let total (team: name): record =
    reduce add none (map (\(name, r) -> if same name team then r else none) results)
  in filter is_new (iota m) |> map (\i -> (names[i], total names[i]))

-- Team names are distinct, so no two teams are placed at the same position:
-- each team moves to the number of teams that are ranked before it.
def rank [t] (table: [t](name, record)): [t](name, record) =
  let before (a: name, x: record) (b: name, y: record): bool =
    points x > points y || (points x == points y && precedes a b)
  let position (team: (name, record)): i64 =
    i64.sum (map (\other -> i64.bool (before other team)) table)
  in scatter (copy table) (map position table) table

def number (x: i32): [2]u8 =
  [if x < 10 then ' ' else '0' + u8.i32 (x / 10), '0' + u8.i32 (x % 10)]

def line (team: name) (cells: [5][2]u8): [width + 26]u8 =
  team ++ flatten (map (" | " ++) cells) ++ "\n" :> [width + 26]u8

def tally (rows: []u8): []u8 =
  let header = line (pad "Team") ["MP", " W", " D", " L", " P"]
  let row (team: name, r: record) =
    line team (map number [r.won + r.drawn + r.lost, r.won, r.drawn, r.lost, points r])
  in flatten ([header] ++ map row (rank (totals (parse rows))))
