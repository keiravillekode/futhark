-- A set is an array of its elements in ascending order, without duplicates.
-- Two elements are the same when each is less than or equal to the other.

def is_empty [n] 't (_: [n]t): bool =
  n == 0

def contains [n] 't (lte: t -> t -> bool) (set: [n]t) (element: t): bool =
  any (\x -> lte x element && lte element x) set

def add [n] 't (lte: t -> t -> bool) (set: [n]t) (element: t): []t =
  if contains lte set element
  then set
  else filter (\x -> lte x element) set ++ [element] ++ filter (\x -> lte element x) set

def from_array [n] 't (lte: t -> t -> bool) (elements: [n]t): []t =
  loop set = [] for element in elements do
    add lte set element

def subset [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): bool =
  all (contains lte set2) set1

def disjoint [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): bool =
  !(any (contains lte set2) set1)

def equal [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): bool =
  n == m && subset lte set1 set2

def intersection [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): []t =
  filter (contains lte set2) set1

def difference [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): []t =
  filter (\x -> !(contains lte set2 x)) set1

def union [n] [m] 't (lte: t -> t -> bool) (set1: [n]t) (set2: [m]t): []t =
  loop set = set1 for element in set2 do
    add lte set element
