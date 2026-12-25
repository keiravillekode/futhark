type position = {column: i64, row: i64}

type location = {start: position, end: position}

type search_result = #found location | #not_found

def search [m] [n] [k] 't (eq: t -> t -> bool) (grid: [m][n]t) (word: [k]t): search_result = ???
