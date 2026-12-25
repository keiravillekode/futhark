# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "strikes and spares depend on where a frame starts, "
            "so they cannot be found by looking at each roll on its own",
            "description": "ten pins with the second roll of a frame is a spare, not a strike",
            "property": "score",
            "input": {"previousRolls": [0, 10, 5, 3] + [0] * 16},
            "expected": 23,
        },
        {
            "comment": "only rolls in the same frame are limited to ten pins, "
            "which a check of every pair of neighbouring rolls gets wrong",
            "description": "the last roll of a frame and the first roll of the next can score more than 10 points",
            "property": "score",
            "input": {"previousRolls": [0, 6, 7, 0] + [0] * 16},
            "expected": 13,
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


FRAMES = 10
PINS = 10


def complete(rolls):
    """Pads rolls with zeros until no roll is missing.

    Every roll is given to `score` at once, so a roll that the canonical data
    rejects becomes a game that `score` must reject. Without padding, such a
    game would also be rejected for being incomplete, and the test would not
    check that the roll itself is found to be invalid.
    """
    rolls = rolls[:]
    i = 0
    for frame in range(FRAMES):
        last = frame == FRAMES - 1
        while len(rolls) < i + 2:
            rolls.append(0)
        strike = rolls[i] == PINS
        spare = not strike and rolls[i] + rolls[i + 1] == PINS
        if last and (strike or spare) and len(rolls) < i + 3:
            rolls.append(0)
        i += 1 if strike and not last else 2
    return rolls


def gen_test_case(prop, description, inp, expected, f):
    rolls = inp["previousRolls"]
    if prop == "roll":
        rolls = complete(rolls + [inp["roll"]])
    rolls = str(rolls) if rolls else "empty([0]i32)"
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- input  {{ {rolls} }}\n")
    if isinstance(expected, dict):
        f.write("-- error: Error*\n\n")
    else:
        f.write(f"-- output {{ {expected} }}\n\n")


def gen_main(f):
    f.write("def main (rolls: []i32): i32 =\n")
    f.write("  score rolls\n")
