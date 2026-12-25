# Instructions append

## Output format

Futhark has no strings or maps, so `count_words` returns two arrays.

The first holds the different words of the sentence, in lower case, each followed by a newline character.
The words are in the order in which they first appear in the sentence.

The second holds the count of each of those words, in the same order.

For example, the sentence `"Go, stop; GO!"` gives `"go\nstop\n"` and `[2, 1]`.

## Apostrophes

An apostrophe is part of a word only when it has a letter or digit on both sides.
