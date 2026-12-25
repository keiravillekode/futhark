# Instructions append

## Input format

The board is a rectangular grid of characters, with `'B'` for a black stone, `'W'` for a white stone and `' '` for an empty intersection.
It has `m` rows and `n` columns, and need not be square.

A coordinate `x` is a column, counted from the left, and a coordinate `y` is a row, counted from the top.
Both start at zero, so the intersection at `x`, `y` is `board[y, x]`.

## Output format

A territory is represented as a grid of booleans with the same shape as the board, with `true` at each intersection that belongs to the territory.

`territory` returns the owner and the territory that includes the given intersection.
If the intersection holds a stone, the owner is `#none` and the territory is empty.
If the coordinate is not on the board, the function should fail, using `assert`.

`territories` returns a record with the combined territory of each owner.
