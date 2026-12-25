-- A set is an array of its elements in ascending order, without duplicates.
-- `lte x y` says whether `x` is less than or equal to `y`.

def from_array [n] 't (lte: t -> t -> bool) (elements: [n]t): []t = ???

def is_empty [n] 't (set: [n]t): bool = ???

def contains [n] 't (lte: t -> t -> bool) (set: [n]t) (element: t): bool = ???

def subset [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): bool = ???

def disjoint [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): bool = ???

def equal [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): bool = ???

def add [n] 't (lte: t -> t -> bool) (set: [n]t) (element: t): []t = ???

def intersection [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): []t = ???

def difference [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): []t = ???

def union [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): []t = ???
