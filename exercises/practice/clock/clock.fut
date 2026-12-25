type clock = {hour: i32, minute: i32}

def create (hour: i32) (minute: i32): clock = ???

def add (c: clock) (minutes: i32): clock = ???

def subtract (c: clock) (minutes: i32): clock = ???

def equal (a: clock) (b: clock): bool = ???

def to_string (c: clock): [5]u8 = ???
