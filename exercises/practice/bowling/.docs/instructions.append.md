# Instructions append

## Scoring a whole game

There is no function for a single roll.
Instead `score` is given all the rolls of a game at once, in the order they were thrown.

## Invalid games

Use `assert` to reject a game that cannot be scored.
That is a game that is not yet complete, a game with rolls after it is over, or a game with a roll that knocks down more pins than are standing or fewer than none.
