type clock = {hour: i32, minute: i32}

def minutes_per_day: i32 = 24 * 60

-- The remainder `%` takes the sign of the divisor, so it is never negative here.
def from_minutes (minutes: i32): clock =
  let minutes = minutes % minutes_per_day
  in {hour = minutes / 60, minute = minutes % 60}

def to_minutes (c: clock): i32 =
  60 * c.hour + c.minute

-- Each term is reduced before it is combined with the others, to avoid overflow.
def create (hour: i32) (minute: i32): clock =
  from_minutes (60 * (hour % 24) + minute % minutes_per_day)

def add (c: clock) (minutes: i32): clock =
  from_minutes (to_minutes c + minutes % minutes_per_day)

def subtract (c: clock) (minutes: i32): clock =
  from_minutes (to_minutes c - minutes % minutes_per_day)

def equal (a: clock) (b: clock): bool =
  to_minutes a == to_minutes b

def to_string (c: clock): [5]u8 =
  let digit (n: i32): u8 = '0' + u8.i32 n
  in [digit (c.hour / 10), digit (c.hour % 10), ':', digit (c.minute / 10), digit (c.minute % 10)]
