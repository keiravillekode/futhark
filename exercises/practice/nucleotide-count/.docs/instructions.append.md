# Instructions append

## A generic tally

Counting nucleotides is one instance of a more general task: counting how often each symbol of an alphabet occurs in a sequence.
So this exercise asks for two functions.

`tally eq alphabet sequence` works for symbols of any type `t`.
As Futhark has no built-in equality for an arbitrary type, the caller supplies the function `eq`, which decides whether two symbols are the same.
The result has one count for each symbol of the alphabet, in the order of the alphabet.
The symbols of the alphabet are all different.
It is an error for the sequence to contain a symbol that is not in the alphabet.

`nucleotide_counts strand` returns the counts of `A`, `C`, `G` and `T`, in that order.
It can be written in terms of `tally`.

## Error handling

Use `assert` to signal an error.
