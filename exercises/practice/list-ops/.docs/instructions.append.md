# Instructions append

## Names

Futhark already has `map`, `filter`, `length`, `foldl`, `foldr` and `reverse`, so the functions in this exercise have a `list_` prefix.

## What you may use

Please do not implement an operation by calling the built-in function that does the same thing.
That rules out `++` and `concat` for `list_append`, `flatten` for `list_concat`, and `filter`, `length`, `map`, `foldl`, `foldr`, `reduce` and `reverse` for the operations of the same name.

Futhark has no recursion, so build the operations from size parameters, indexing, `loop`, `tabulate` and in-place updates (`with`).
You are welcome to use one of your own operations to implement another.

## Generic functions

Each function works for every element type, so it has type parameters such as `'t` as well as size parameters such as `[n]`.
The tests use numbers, booleans, characters and arrays as elements.

The function passed to `list_foldl` takes the accumulator first and then the element.
The function passed to `list_foldr` takes the element first and then the accumulator.
The accumulator and the elements may have different types.

## Lists of lists

All the rows of a Futhark array have the same length, so `list_concat` takes `n` lists that each have `m` elements.
The result has `n * m` elements.
