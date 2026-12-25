type status = #finished | #loop

type result = {status: status, cards: i64, tricks: i64}

def simulate_game [n] [m] (player_a: [n]u8) (player_b: [m]u8): result = ???
