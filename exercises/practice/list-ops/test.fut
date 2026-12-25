import "list_ops"

-- append empty lists
-- ==
-- entry: test_append
-- input  { empty([0]i32) empty([0]i32) }
-- output { empty([0]i32) }

-- append list to empty list
-- ==
-- entry: test_append
-- input  { empty([0]i32) [1, 2, 3, 4] }
-- output { [1, 2, 3, 4] }

-- append empty list to list
-- ==
-- entry: test_append
-- input  { [1, 2, 3, 4] empty([0]i32) }
-- output { [1, 2, 3, 4] }

-- append non-empty lists
-- ==
-- entry: test_append
-- input  { [1, 2] [2, 3, 4, 5] }
-- output { [1, 2, 2, 3, 4, 5] }

-- concat empty list
-- ==
-- entry: test_concat
-- input  { empty([0][0]i32) }
-- output { empty([0]i32) }

-- filter empty list
-- ==
-- entry: test_filter_odd
-- input  { empty([0]i32) }
-- output { empty([0]i32) }

-- filter non-empty list
-- ==
-- entry: test_filter_odd
-- input  { [1, 2, 3, 5] }
-- output { [1, 3, 5] }

-- length empty list
-- ==
-- entry: test_length
-- input  { empty([0]i32) }
-- output { 0i64 }

-- length non-empty list
-- ==
-- entry: test_length
-- input  { [1, 2, 3, 4] }
-- output { 4i64 }

-- map empty list
-- ==
-- entry: test_map_increment
-- input  { empty([0]i32) }
-- output { empty([0]i32) }

-- map non-empty list
-- ==
-- entry: test_map_increment
-- input  { [1, 3, 5, 7] }
-- output { [2, 4, 6, 8] }

-- foldl empty list
-- ==
-- entry: test_foldl_multiply
-- input  { 2 empty([0]i32) }
-- output { 2 }

-- foldl direction independent function applied to non-empty list
-- ==
-- entry: test_foldl_add
-- input  { 5 [1, 2, 3, 4] }
-- output { 15 }

-- foldl direction dependent function applied to non-empty list
-- ==
-- entry: test_foldl_divide
-- input  { 24.0 [1.0, 2.0, 3.0, 4.0] }
-- output { 64.0 }

-- foldr empty list
-- ==
-- entry: test_foldr_multiply
-- input  { 2 empty([0]i32) }
-- output { 2 }

-- foldr direction independent function applied to non-empty list
-- ==
-- entry: test_foldr_add
-- input  { 5 [1, 2, 3, 4] }
-- output { 15 }

-- foldr direction dependent function applied to non-empty list
-- ==
-- entry: test_foldr_divide
-- input  { 24.0 [1.0, 2.0, 3.0, 4.0] }
-- output { 9.0 }

-- reverse empty list
-- ==
-- entry: test_reverse
-- input  { empty([0]i32) }
-- output { empty([0]i32) }

-- reverse non-empty even-length list
-- ==
-- entry: test_reverse
-- input  { [1, 3, 5, 7] }
-- output { [7, 5, 3, 1] }

-- reverse non-empty odd-length list
-- ==
-- entry: test_reverse
-- input  { [1, 3, 5, 7, 9, 11, 13] }
-- output { [13, 11, 9, 7, 5, 3, 1] }

-- generic: the elements are characters
-- append strings
-- ==
-- entry: test_append_chars
-- input  { "abc" "de" }
-- output { "abcde" }

-- generic: the elements are themselves arrays
-- append lists of pairs
-- ==
-- entry: test_append_rows
-- input  { [[1, 2]] [[3, 4], [5, 6]] }
-- output { [[1, 2], [3, 4], [5, 6]] }

-- replaces the canonical case, whose lists have different lengths
-- concatenate lists of equal length
-- ==
-- entry: test_concat
-- input  { [[1, 2], [3, 4], [5, 6]] }
-- output { [1, 2, 3, 4, 5, 6] }

-- there are three lists but no elements: catches looking at an element to learn about the lists, and dividing by the length of a list
-- concatenate empty lists
-- ==
-- entry: test_concat
-- input  { empty([3][0]i32) }
-- output { empty([0]i32) }

-- generic: the elements are characters
-- concatenate strings
-- ==
-- entry: test_concat_chars
-- input  { ["one", "two", "six"] }
-- output { "onetwosix" }

-- replaces the canonical case of nested lists, which are not all the same length; only one level is flattened
-- concatenate lists of lists
-- ==
-- entry: test_concat_rows
-- input  { [[[1, 2], [3, 4]], [[5, 6], [7, 8]]] }
-- output { [[1, 2], [3, 4], [5, 6], [7, 8]] }

-- the result is empty although the list is not: catches taking a default value from the result
-- filter list with no values that satisfy the filter function
-- ==
-- entry: test_filter_odd
-- input  { [2, 4, 6] }
-- output { empty([0]i32) }

-- kept values stay in their original order, and -3 % 2 is 1 in Futhark: catches results that are sorted or have lost their sign
-- filter list with negative values
-- ==
-- entry: test_filter_odd
-- input  { [5, -3, 4, 1, -2] }
-- output { [5, -3, 1] }

-- generic: the elements are characters
-- filter string
-- ==
-- entry: test_filter_uppercase
-- input  { "Hello, World!" }
-- output { "HW" }

-- generic: the elements are themselves arrays
-- filter list of pairs
-- ==
-- entry: test_filter_ascending
-- input  { [[1, 2], [4, 3], [5, 5], [6, 9]] }
-- output { [[1, 2], [6, 9]] }

-- generic: the elements are booleans
-- length of list of booleans
-- ==
-- entry: test_length_bools
-- input  { [true, false, true] }
-- output { 3i64 }

-- the length is the number of lists, not the number of their elements
-- length of list of lists
-- ==
-- entry: test_length_rows
-- input  { [[1, 2, 3], [4, 5, 6]] }
-- output { 2i64 }

-- there are four lists even though there are no elements
-- length of list of empty lists
-- ==
-- entry: test_length_rows
-- input  { empty([4][0]i32) }
-- output { 4i64 }

-- generic: the function turns floating-point numbers into booleans
-- map to a different type
-- ==
-- entry: test_map_is_negative
-- input  { [1.5, -2.0, 0.0, -0.25] }
-- output { [false, true, false, true] }

-- generic: the elements of the argument are arrays
-- map lists to their first elements
-- ==
-- entry: test_map_first
-- input  { [[1, 2], [3, 4], [5, 6]] }
-- output { [1, 3, 5] }

-- generic: the elements of the result are arrays
-- map characters to strings
-- ==
-- entry: test_map_twice
-- input  { "abc" }
-- output { ["aa", "bb", "cc"] }

-- subtraction of integers is neither commutative nor associative: catches folding from the wrong end or swapping the arguments
-- foldl with subtraction
-- ==
-- entry: test_foldl_subtract
-- input  { 10 [1, 2, 3, 4] }
-- output { 0 }

-- generic: the accumulator is a number and the elements are characters; the order of the digits shows the direction
-- foldl with accumulator of a different type
-- ==
-- entry: test_foldl_digits
-- input  { 0i64 "1234" }
-- output { 1234i64 }

-- the initial value is the result for an empty list, whatever the types
-- foldl empty string
-- ==
-- entry: test_foldl_digits
-- input  { 7i64 "" }
-- output { 7i64 }

-- subtraction of integers is neither commutative nor associative: catches folding from the wrong end or swapping the arguments
-- foldr with subtraction
-- ==
-- entry: test_foldr_subtract
-- input  { 10 [1, 2, 3, 4] }
-- output { 8 }

-- generic: the accumulator is a number and the elements are characters; the order of the digits shows the direction
-- foldr with accumulator of a different type
-- ==
-- entry: test_foldr_digits
-- input  { 0i64 "1234" }
-- output { 4321i64 }

-- generic: the elements are characters
-- reverse string
-- ==
-- entry: test_reverse_chars
-- input  { "stressed" }
-- output { "desserts" }

-- replaces the canonical case, whose lists have different lengths; the lists themselves are not reversed
-- reverse list of lists of equal length
-- ==
-- entry: test_reverse_rows
-- input  { [[1, 2], [3, 4], [5, 6]] }
-- output { [[5, 6], [3, 4], [1, 2]] }

entry test_append (xs: []i32) (ys: []i32): []i32 =
  list_append xs ys

entry test_append_chars (xs: []u8) (ys: []u8): []u8 =
  list_append xs ys

entry test_append_rows (xs: [][2]i32) (ys: [][2]i32): [][2]i32 =
  list_append xs ys

entry test_concat (xss: [][]i32): []i32 =
  list_concat xss

entry test_concat_chars (xss: [][]u8): []u8 =
  list_concat xss

entry test_concat_rows (xsss: [][][]i32): [][]i32 =
  list_concat xsss

entry test_filter_odd (xs: []i32): []i32 =
  list_filter (\x -> x % 2 == 1) xs

entry test_filter_uppercase (xs: []u8): []u8 =
  list_filter (\c -> 'A' <= c && c <= 'Z') xs

entry test_filter_ascending (xs: [][2]i32): [][2]i32 =
  list_filter (\row -> row[0] < row[1]) xs

entry test_length (xs: []i32): i64 =
  list_length xs

entry test_length_bools (xs: []bool): i64 =
  list_length xs

entry test_length_rows (xs: [][]i32): i64 =
  list_length xs

entry test_map_increment (xs: []i32): []i32 =
  list_map (+ 1) xs

entry test_map_is_negative (xs: []f64): []bool =
  list_map (< 0) xs

entry test_map_first (xs: [][2]i32): []i32 =
  list_map (\row -> row[0]) xs

entry test_map_twice (xs: []u8): [][2]u8 =
  list_map (\c -> [c, c]) xs

entry test_foldl_multiply (initial: i32) (xs: []i32): i32 =
  list_foldl (\acc el -> el * acc) initial xs

entry test_foldl_add (initial: i32) (xs: []i32): i32 =
  list_foldl (\acc el -> el + acc) initial xs

entry test_foldl_divide (initial: f64) (xs: []f64): f64 =
  list_foldl (\acc el -> el / acc) initial xs

entry test_foldl_subtract (initial: i32) (xs: []i32): i32 =
  list_foldl (\acc el -> acc - el) initial xs

entry test_foldl_digits (initial: i64) (xs: []u8): i64 =
  list_foldl (\acc el -> 10 * acc + i64.u8 (el - '0')) initial xs

entry test_foldr_multiply (initial: i32) (xs: []i32): i32 =
  list_foldr (\el acc -> el * acc) initial xs

entry test_foldr_add (initial: i32) (xs: []i32): i32 =
  list_foldr (\el acc -> el + acc) initial xs

entry test_foldr_divide (initial: f64) (xs: []f64): f64 =
  list_foldr (\el acc -> el / acc) initial xs

entry test_foldr_subtract (initial: i32) (xs: []i32): i32 =
  list_foldr (\el acc -> el - acc) initial xs

entry test_foldr_digits (initial: i64) (xs: []u8): i64 =
  list_foldr (\el acc -> 10 * acc + i64.u8 (el - '0')) initial xs

entry test_reverse (xs: []i32): []i32 =
  list_reverse xs

entry test_reverse_chars (xs: []u8): []u8 =
  list_reverse xs

entry test_reverse_rows (xs: [][2]i32): [][2]i32 =
  list_reverse xs
