# Instructions append

## Input and output format

Futhark has no dictionaries, so both mappings are represented with arrays.

The legacy data is given as an array of scores, and a string with one line of letters for each score.
Every line ends with a newline character, and the letters on line `i` are worth `scores[i]`.
For example, the scores `[1, 2]` and the letters `"AE\nDG\n"` mean that `A` and `E` are worth 1 point, while `D` and `G` are worth 2 points.

The result is a pair of arrays of the same length: the lower-case letters in alphabetical order, and the score of each of those letters.
For the example above, the result is `("adeg", [1, 2, 1, 2])`.

## Generic scores

Nothing in this transformation depends on what a score is, so `transform` is generic in the type `t` of the scores.
The tests use it with integers, floating point numbers and booleans.
