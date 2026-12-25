type owner = #black | #white | #none

type territories [m] [n] = {black: [m][n]bool, white: [m][n]bool, none: [m][n]bool}

def territory [m] [n] (board: [m][n]u8) (x: i64) (y: i64): (owner, [m][n]bool) = ???

def territories [m] [n] (board: [m][n]u8): territories [m] [n] = ???
