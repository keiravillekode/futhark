# Instructions append

## Input and output format

The range runs from `min` to `max`, both inclusive, and `min` is at least `1`.

Return the palindrome together with its factors.
Each pair of factors is an array `[a, b]` with `a <= b`, and the pairs are ordered by increasing `a`.

If no product in the range is a palindrome, return `0` and an empty array of factors.

## Error handling

Use `assert` to reject a range where `min` is more than `max`.
