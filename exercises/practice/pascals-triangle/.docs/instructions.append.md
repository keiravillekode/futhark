# Instructions append

## Output format

All the rows of a Futhark array have the same length, so the triangle is returned as a square.
`rows count` has `count` rows of `count` numbers, and each row is padded on the right with zeros.

For example, `rows 4` is:

```text
[[1, 0, 0, 0],
 [1, 1, 0, 0],
 [1, 2, 1, 0],
 [1, 3, 3, 1]]
```

## Large triangles

The numbers are of type `i64`.
Every number in the first 67 rows fits in an `i64`, and the tests go that far.
Products of these numbers, such as factorials, do not fit.
