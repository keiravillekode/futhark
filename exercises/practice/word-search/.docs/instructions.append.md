# Instructions append

## Generic search

`search` looks for a single word.
It is generic: the grid and the word may hold values of any type `t`, not only letters.
Values of an unknown type cannot be compared with `==`, so the first argument of `search` is the function to use to decide whether two values are equal.

## Output format

When the word is found, the result is `#found` with the positions of its first and last letters.
Rows are numbered from 1 at the top of the grid, and columns are numbered from 1 at the left.

When the word is not in the grid, the result is `#not_found`.

In the tests, a word never appears in more than one place.
