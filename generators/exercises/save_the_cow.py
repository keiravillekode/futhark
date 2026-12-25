# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "a wrong letter is a failure every time it is guessed, "
            "not only the first time",
            "description": "Feeding an incorrect letter twice counts as two failures",
            "property": "guess",
            "input": {"word": "loot", "guesses": ["a", "a"]},
            "expected": {
                "state": "Ongoing",
                "maskedWord": "____",
                "remainingFailures": 7,
            },
        },
        {
            "comment": "a lost game must be checked before looking at the letter, "
            "even when the letter would be correct",
            "description": "Guessing a correct letter after a lose is error",
            "property": "guess",
            "input": {
                "word": "loot",
                "guesses": ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "t"],
            },
            "expected": {"error": "cannot guess after the game is lost"},
        },
        {
            "comment": "every other word has four letters; "
            "this one checks that the word length is not fixed "
            "and that letters far apart are revealed together",
            "description": "Winning with a longer word",
            "property": "guess",
            "input": {"word": "spaceship", "guesses": list("spzachie")},
            "expected": {
                "state": "Win",
                "maskedWord": "spaceship",
                "remainingFailures": 8,
            },
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    word = inp["word"]
    guesses = "".join(inp["guesses"])
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{word}" "{guesses}" }}\n')
    if "error" in expected:
        f.write("-- error: Error*\n\n")
    else:
        state = expected["state"].lower()
        masked_word = expected["maskedWord"]
        remaining_failures = expected["remainingFailures"]
        f.write(f'-- output {{ "{state}" "{masked_word}" {remaining_failures} }}\n\n')


def gen_main(f):
    f.write("local def name (s: status): []u8 =\n")
    f.write("  match s\n")
    f.write('    case #ongoing -> "ongoing"\n')
    f.write('    case #win     -> "win"\n')
    f.write('    case #lose    -> "lose"\n\n')
    f.write("def main [n] (word: [n]u8) (guesses: []u8): ([]u8, [n]u8, i32) =\n")
    f.write("  let g = foldl guess (new_game word) guesses\n")
    f.write("  in (name g.status, g.masked_word, g.remaining_failures)\n")
