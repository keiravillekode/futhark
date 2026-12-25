# Instructions append

## Keys

Futhark functions are pure, so they cannot generate a random key.
A key is always provided, as the first argument of `encode` and `decode`.

The key contains at least one letter, and may be shorter or longer than the text.
The result has the same length as the text.
