def list_append [n] [m] 't (xs: [n]t) (ys: [m]t): [n + m]t = ???

def list_concat [n] [m] 't (xss: [n][m]t): [n * m]t = ???

def list_filter [n] 't (p: t -> bool) (xs: [n]t): []t = ???

def list_length [n] 't (xs: [n]t): i64 = ???

def list_map [n] 'a 'b (f: a -> b) (xs: [n]a): [n]b = ???

def list_foldl [n] 'a 'b (f: b -> a -> b) (initial: b) (xs: [n]a): b = ???

def list_foldr [n] 'a 'b (f: a -> b -> b) (initial: b) (xs: [n]a): b = ???

def list_reverse [n] 't (xs: [n]t): [n]t = ???
