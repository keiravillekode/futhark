import json

MAIN = """\
-- The start column, start row, end column and end row.
-- These are all zero when the word is not found.
local def encode (result: search_result): [4]i32 =
  match result
    case #found {start, end} ->
      map i32.i64 [start.column, start.row, end.column, end.row]
    case #not_found -> [0, 0, 0, 0]

local def lower (c: u8): u8 =
  if 'A' <= c && c <= 'Z' then c + ('a' - 'A') else c

entry test_search (grid: [][]u8) (word: []u8): [4]i32 =
  encode (search (==) grid word)

entry test_search_ignoring_case (grid: [][]u8) (word: []u8): [4]i32 =
  encode (search (\\a b -> lower a == lower b) grid word)

entry test_search_numbers (grid: [][]i32) (word: []i32): [4]i32 =
  encode (search (==) grid word)
"""

# Every letter is different, so each word can only be found in one place.
LETTERS = ["abcdef", "ghijkl", "mnopqr", "stuvwx"]

NUMBERS = [[1, 2, 3], [4, 5, 6]]

BORDER = (
    "the word touches the border of a grid that is not square, "
    "to catch a wrong bound in this direction"
)


def found(start_column, start_row, end_column, end_row):
    return {
        "start": {"column": start_column, "row": start_row},
        "end": {"column": end_column, "row": end_row},
    }


def extra(comment, description, word, expected, grid=LETTERS, prop="search"):
    return {
        "comment": comment,
        "description": description,
        "property": prop,
        "input": {"grid": grid, "wordsToSearchFor": [word]},
        "expected": {str(word): expected},
    }


# The extra cases target corner cases of common solution algorithms,
# and check that `search` is generic.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        extra(
            BORDER,
            "Should locate a left to right word that fills the last row",
            "stuvwx",
            found(1, 4, 6, 4),
        ),
        extra(
            BORDER,
            "Should locate a right to left word that fills the first row",
            "fedcba",
            found(6, 1, 1, 1),
        ),
        extra(
            BORDER,
            "Should locate a top to bottom word that fills the first column",
            "agms",
            found(1, 1, 1, 4),
        ),
        extra(
            BORDER,
            "Should locate a bottom to top word that fills the last column",
            "xrlf",
            found(6, 4, 6, 1),
        ),
        extra(
            BORDER,
            "Should locate a top left to bottom right word from corner to border",
            "ahov",
            found(1, 1, 4, 4),
        ),
        extra(
            BORDER,
            "Should locate a bottom right to top left word from corner to border",
            "xqjc",
            found(6, 4, 3, 1),
        ),
        extra(
            BORDER,
            "Should locate a bottom left to top right word from corner to border",
            "snid",
            found(1, 4, 4, 1),
        ),
        extra(
            BORDER,
            "Should locate a top right to bottom left word from corner to border",
            "fkpu",
            found(6, 1, 3, 4),
        ),
        extra(
            "the letters are evenly spaced when the rows are joined end to end, "
            "which catches a search of the flattened grid",
            "Should not wrap around diagonally to find a word",
            "els",
            None,
        ),
        extra(
            "the whole last row matches, then the word runs off the grid, "
            "which catches a missing bounds check",
            "Should not locate a word that continues beyond the grid",
            "stuvwxy",
            None,
        ),
        extra(
            "a word of one letter starts and ends in the same place, "
            "whatever the direction",
            "Should locate a word of a single letter",
            "p",
            found(4, 3, 4, 3),
        ),
        extra(
            "the equality function is used to compare letters, "
            "here ignoring case",
            "Should locate a word using the given equality",
            "SnId",
            found(1, 4, 4, 1),
            prop="search_ignoring_case",
        ),
        extra(
            "search is generic: the grid need not hold letters",
            "Should locate a word of numbers",
            [6, 2],
            found(3, 2, 2, 1),
            grid=NUMBERS,
            prop="search_numbers",
        ),
        extra(
            "search is generic: the grid need not hold letters",
            "Should fail to locate a word of numbers",
            [1, 5, 3],
            None,
            grid=NUMBERS,
            prop="search_numbers",
        ),
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(value):
    return json.dumps(value)


# The (grid, word) pairs that already have a test.
tested = set()


# `search` takes a single word, so a case that searches for several words
# becomes one test per word.
# Most canonical cases repeat the words of earlier cases, and add a new one.
# A word that has already been searched for in the same grid is skipped.
def gen_test_case(prop, description, inp, expected, f):
    grid = inp["grid"]
    words = []
    for word in inp["wordsToSearchFor"]:
        key = serialize([grid, word])
        if key not in tested:
            tested.add(key)
            words.append(word)

    note = comment(description)
    for word in words:
        location = expected[str(word)]
        if location is None:
            output = [0, 0, 0, 0]
        else:
            start = location["start"]
            end = location["end"]
            output = [start["column"], start["row"], end["column"], end["row"]]
        if note:
            f.write(f"-- {note}\n")
        if len(words) == 1:
            f.write(f"-- {description}\n")
        else:
            f.write(f"-- {description}: {word}\n")
        f.write("-- ==\n")
        f.write(f"-- entry: test_{prop}\n")
        f.write(f"-- input  {{ {serialize(grid)} {serialize(word)} }}\n")
        f.write(f"-- output {{ {output} }}\n\n")


def gen_main(f):
    f.write(MAIN)
