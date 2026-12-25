type status = #ongoing | #win | #lose

type game [n] = {
  word: [n]u8,
  masked_word: [n]u8,
  remaining_failures: i32,
  status: status
}

def new_game [n] (word: [n]u8): game [n] = ???

def guess [n] (g: game [n]) (letter: u8): game [n] = ???
