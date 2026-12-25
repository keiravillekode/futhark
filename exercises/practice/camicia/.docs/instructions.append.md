# Instructions append

## Input and output format

Each deck is given as a string with one character per card, the top of the deck first.
The cards are `2` to `9`, `T` for the 10, and `J`, `Q`, `K` and `A`.

The decks need not be the same size, and together they may hold more than 52 cards.

## Detecting a loop

Futhark has no hash maps or sets, so consider how to remember earlier states of the game in arrays.
The state of the game includes which player starts the next round.
If the decks are the same as before but the other player starts, the game has not entered a loop.
