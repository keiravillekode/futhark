# Instructions append

## Game state

Futhark values are immutable, so a game is a value: `new_game` returns the game for a secret word, and `guess` returns the game that follows a guessed letter.

The `masked_word` shows the letters revealed so far, with `'_'` in place of each letter still hidden.
The secret word never contains `'_'`.

The `remaining_failures` field counts the incorrect guesses the player can still make without losing.
It starts at `9` and stays at `0` when the game is lost.

Guessing a letter that is already revealed counts as an incorrect guess.

## Error handling

Use `assert` to reject a guess made after the game is won or lost.
