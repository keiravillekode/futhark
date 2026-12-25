import "custom_set"

-- sets with no elements are empty
-- ==
-- entry: test_empty
-- input  { empty([0]i32) }
-- output { true }

-- sets with elements are not empty
-- ==
-- entry: test_empty
-- input  { [1] }
-- output { false }

-- nothing is contained in an empty set
-- ==
-- entry: test_contains
-- input  { empty([0]i32) 1 }
-- output { false }

-- when the element is in the set
-- ==
-- entry: test_contains
-- input  { [1, 2, 3] 1 }
-- output { true }

-- when the element is not in the set
-- ==
-- entry: test_contains
-- input  { [1, 2, 3] 4 }
-- output { false }

-- empty set is a subset of another empty set
-- ==
-- entry: test_subset
-- input  { empty([0]i32) empty([0]i32) }
-- output { true }

-- empty set is a subset of non-empty set
-- ==
-- entry: test_subset
-- input  { empty([0]i32) [1] }
-- output { true }

-- non-empty set is not a subset of empty set
-- ==
-- entry: test_subset
-- input  { [1] empty([0]i32) }
-- output { false }

-- set is a subset of set with exact same elements
-- ==
-- entry: test_subset
-- input  { [1, 2, 3] [1, 2, 3] }
-- output { true }

-- set is a subset of larger set with same elements
-- ==
-- entry: test_subset
-- input  { [1, 2, 3] [4, 1, 2, 3] }
-- output { true }

-- set is not a subset of set that does not contain its elements
-- ==
-- entry: test_subset
-- input  { [1, 2, 3] [4, 1, 3] }
-- output { false }

-- the empty set is disjoint with itself
-- ==
-- entry: test_disjoint
-- input  { empty([0]i32) empty([0]i32) }
-- output { true }

-- empty set is disjoint with non-empty set
-- ==
-- entry: test_disjoint
-- input  { empty([0]i32) [1] }
-- output { true }

-- non-empty set is disjoint with empty set
-- ==
-- entry: test_disjoint
-- input  { [1] empty([0]i32) }
-- output { true }

-- sets are not disjoint if they share an element
-- ==
-- entry: test_disjoint
-- input  { [1, 2] [2, 3] }
-- output { false }

-- sets are disjoint if they share no elements
-- ==
-- entry: test_disjoint
-- input  { [1, 2] [3, 4] }
-- output { true }

-- empty sets are equal
-- ==
-- entry: test_equal
-- input  { empty([0]i32) empty([0]i32) }
-- output { true }

-- empty set is not equal to non-empty set
-- ==
-- entry: test_equal
-- input  { empty([0]i32) [1, 2, 3] }
-- output { false }

-- non-empty set is not equal to empty set
-- ==
-- entry: test_equal
-- input  { [1, 2, 3] empty([0]i32) }
-- output { false }

-- sets with the same elements are equal
-- ==
-- entry: test_equal
-- input  { [1, 2] [2, 1] }
-- output { true }

-- sets with different elements are not equal
-- ==
-- entry: test_equal
-- input  { [1, 2, 3] [1, 2, 4] }
-- output { false }

-- set is not equal to larger set with same elements
-- ==
-- entry: test_equal
-- input  { [1, 2, 3] [1, 2, 3, 4] }
-- output { false }

-- set is equal to a set constructed from an array with duplicates
-- ==
-- entry: test_equal
-- input  { [1] [1, 1] }
-- output { true }

-- add to empty set
-- ==
-- entry: test_add
-- input  { empty([0]i32) 3 }
-- output { [3] }

-- add to non-empty set
-- ==
-- entry: test_add
-- input  { [1, 2, 4] 3 }
-- output { [1, 2, 3, 4] }

-- adding an existing element does not change the set
-- ==
-- entry: test_add
-- input  { [1, 2, 3] 3 }
-- output { [1, 2, 3] }

-- intersection of two empty sets is an empty set
-- ==
-- entry: test_intersection
-- input  { empty([0]i32) empty([0]i32) }
-- output { empty([0]i32) }

-- intersection of an empty set and non-empty set is an empty set
-- ==
-- entry: test_intersection
-- input  { empty([0]i32) [3, 2, 5] }
-- output { empty([0]i32) }

-- intersection of a non-empty set and an empty set is an empty set
-- ==
-- entry: test_intersection
-- input  { [1, 2, 3, 4] empty([0]i32) }
-- output { empty([0]i32) }

-- intersection of two sets with no shared elements is an empty set
-- ==
-- entry: test_intersection
-- input  { [1, 2, 3] [4, 5, 6] }
-- output { empty([0]i32) }

-- intersection of two sets with shared elements is a set of the shared elements
-- ==
-- entry: test_intersection
-- input  { [1, 2, 3, 4] [3, 2, 5] }
-- output { [2, 3] }

-- difference of two empty sets is an empty set
-- ==
-- entry: test_difference
-- input  { empty([0]i32) empty([0]i32) }
-- output { empty([0]i32) }

-- difference of empty set and non-empty set is an empty set
-- ==
-- entry: test_difference
-- input  { empty([0]i32) [3, 2, 5] }
-- output { empty([0]i32) }

-- difference of a non-empty set and an empty set is the non-empty set
-- ==
-- entry: test_difference
-- input  { [1, 2, 3, 4] empty([0]i32) }
-- output { [1, 2, 3, 4] }

-- difference of two non-empty sets is a set of elements that are only in the first set
-- ==
-- entry: test_difference
-- input  { [3, 2, 1] [2, 4] }
-- output { [1, 3] }

-- difference removes all duplicates in the first set
-- ==
-- entry: test_difference
-- input  { [1, 1] [1] }
-- output { empty([0]i32) }

-- union of empty sets is an empty set
-- ==
-- entry: test_union
-- input  { empty([0]i32) empty([0]i32) }
-- output { empty([0]i32) }

-- union of an empty set and non-empty set is the non-empty set
-- ==
-- entry: test_union
-- input  { empty([0]i32) [2] }
-- output { [2] }

-- union of a non-empty set and empty set is the non-empty set
-- ==
-- entry: test_union
-- input  { [1, 3] empty([0]i32) }
-- output { [1, 3] }

-- union of non-empty sets contains all unique elements
-- ==
-- entry: test_union
-- input  { [1, 3] [2, 3] }
-- output { [1, 2, 3] }

-- the canonical data has no cases for making a set
-- set from an empty array
-- ==
-- entry: test_from_array
-- input  { empty([0]i32) }
-- output { empty([0]i32) }

-- the canonical data has no cases for making a set; a duplicate comes both next to and apart from its twin
-- set from an array is in ascending order without duplicates
-- ==
-- entry: test_from_array
-- input  { [3, -1, 3, 2, -1, -1] }
-- output { [-1, 2, 3] }

-- generic: the elements are characters
-- set of characters
-- ==
-- entry: test_from_array_chars
-- input  { "mississippi" }
-- output { "imps" }

-- generic: the ordering is the one passed in, not the usual one
-- set in descending order
-- ==
-- entry: test_from_array_descending
-- input  { [2, 9, 4, 9, 1] }
-- output { [9, 4, 2, 1] }

-- generic: the elements are arrays, ordered by first then second number; pairs that share one number are still different
-- set of pairs
-- ==
-- entry: test_from_array_pairs
-- input  { [[1, 2], [0, 5], [1, 2], [1, 0], [0, 5]] }
-- output { [[0, 5], [1, 0], [1, 2]] }

-- catches a search of the sorted array that finds where the element belongs and does not check that it is there
-- when the element is between two elements of the set
-- ==
-- entry: test_contains
-- input  { [1, 3, 5] 4 }
-- output { false }

-- generic: the elements are arrays, and pairs that share one number are still different
-- pair is not in the set when only its first number matches
-- ==
-- entry: test_contains_pairs
-- input  { [[1, 2], [3, 4]] [1, 4] }
-- output { false }

-- generic: the elements are characters
-- set of characters is a subset
-- ==
-- entry: test_subset_chars
-- input  { "steel" "telescope" }
-- output { true }

-- generic: the ordering is the one passed in, not the usual one
-- sets in descending order are not disjoint if they share an element
-- ==
-- entry: test_disjoint_descending
-- input  { [9, 8, 1] [1, 0] }
-- output { false }

-- generic: the elements are floating-point numbers
-- sets of floating-point numbers are equal
-- ==
-- entry: test_equal_floats
-- input  { [2.5, -1.0, 0.5] [0.5, 2.5, -1.0, 2.5] }
-- output { true }

-- the new element goes at the very start: catches an off-by-one error in finding its place
-- add an element smaller than all others
-- ==
-- entry: test_add
-- input  { [2, 4, 6] 1 }
-- output { [1, 2, 4, 6] }

-- the new element goes at the very end: catches an off-by-one error in finding its place
-- add an element larger than all others
-- ==
-- entry: test_add
-- input  { [2, 4, 6] 7 }
-- output { [2, 4, 6, 7] }

-- generic: the elements are floating-point numbers
-- add to set of floating-point numbers
-- ==
-- entry: test_add_floats
-- input  { [0.5, 2.5] 1.25 }
-- output { [0.5, 1.25, 2.5] }

-- generic: the ordering is the one passed in, not the usual one
-- add to set in descending order
-- ==
-- entry: test_add_descending
-- input  { [9, 5, 1] 7 }
-- output { [9, 7, 5, 1] }

-- generic: the elements are characters
-- intersection of sets of characters
-- ==
-- entry: test_intersection_chars
-- input  { "futhark" "haskell" }
-- output { "ahk" }

-- generic: the elements are arrays
-- difference of sets of pairs
-- ==
-- entry: test_difference_pairs
-- input  { [[1, 2], [3, 4], [5, 6]] [[3, 4], [1, 3]] }
-- output { [[1, 2], [5, 6]] }

-- catches a merge of the two sorted arrays that stops when one of them runs out, and a union that only appends
-- union of sets where one has elements both below and above the other
-- ==
-- entry: test_union
-- input  { [5, 6, 7] [1, 6, 9, 10] }
-- output { [1, 5, 6, 7, 9, 10] }

-- generic: the ordering is the one passed in, not the usual one
-- union of sets in descending order
-- ==
-- entry: test_union_descending
-- input  { [8, 3] [9, 3, 1] }
-- output { [9, 8, 3, 1] }

local def lte_pair (x: [2]i32) (y: [2]i32): bool =
  x[0] < y[0] || (x[0] == y[0] && x[1] <= y[1])

entry test_from_array (elements: []i32): []i32 =
  from_array (i32.<=) elements

entry test_from_array_chars (elements: []u8): []u8 =
  from_array (u8.<=) elements

entry test_from_array_descending (elements: []i32): []i32 =
  from_array (i32.>=) elements

entry test_from_array_pairs (elements: [][2]i32): [][2]i32 =
  from_array lte_pair elements

entry test_empty (set: []i32): bool =
  is_empty (from_array (i32.<=) set)

entry test_contains (set: []i32) (element: i32): bool =
  contains (i32.<=) (from_array (i32.<=) set) element

entry test_contains_pairs (set: [][2]i32) (element: [2]i32): bool =
  contains lte_pair (from_array lte_pair set) element

entry test_subset (set1: []i32) (set2: []i32): bool =
  subset (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_subset_chars (set1: []u8) (set2: []u8): bool =
  subset (u8.<=) (from_array (u8.<=) set1) (from_array (u8.<=) set2)

entry test_disjoint (set1: []i32) (set2: []i32): bool =
  disjoint (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_disjoint_descending (set1: []i32) (set2: []i32): bool =
  disjoint (i32.>=) (from_array (i32.>=) set1) (from_array (i32.>=) set2)

entry test_equal (set1: []i32) (set2: []i32): bool =
  equal (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_equal_floats (set1: []f64) (set2: []f64): bool =
  equal (f64.<=) (from_array (f64.<=) set1) (from_array (f64.<=) set2)

entry test_add (set: []i32) (element: i32): []i32 =
  add (i32.<=) (from_array (i32.<=) set) element

entry test_add_floats (set: []f64) (element: f64): []f64 =
  add (f64.<=) (from_array (f64.<=) set) element

entry test_add_descending (set: []i32) (element: i32): []i32 =
  add (i32.>=) (from_array (i32.>=) set) element

entry test_intersection (set1: []i32) (set2: []i32): []i32 =
  intersection (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_intersection_chars (set1: []u8) (set2: []u8): []u8 =
  intersection (u8.<=) (from_array (u8.<=) set1) (from_array (u8.<=) set2)

entry test_difference (set1: []i32) (set2: []i32): []i32 =
  difference (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_difference_pairs (set1: [][2]i32) (set2: [][2]i32): [][2]i32 =
  difference lte_pair (from_array lte_pair set1) (from_array lte_pair set2)

entry test_union (set1: []i32) (set2: []i32): []i32 =
  union (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_union_descending (set1: []i32) (set2: []i32): []i32 =
  union (i32.>=) (from_array (i32.>=) set1) (from_array (i32.>=) set2)
