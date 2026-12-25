HEADER = "Team                           | MP |  W |  D |  L |  P"


def row(team, played, won, drawn, lost, points):
    return f"{team:30} | {played:2} | {won:2} | {drawn:2} | {lost:2} | {points:2}"


# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "the canonical team names all start with different "
            "letters; here whole names must be compared, both to tell teams "
            "apart and to order them, and one name is the start of another",
            "description": "team names that start alike are different teams",
            "property": "tally",
            "input": {
                "rows": [
                    "Devastating Donkeys;Devastating Dingoes;draw",
                    "Devastating Donkeys Reserves;Devastating Donkeys;draw",
                    "Devastating Dingoes;Devastating Donkeys Reserves;draw",
                ]
            },
            "expected": [
                HEADER,
                row("Devastating Dingoes", 2, 0, 2, 0, 2),
                row("Devastating Donkeys", 2, 0, 2, 0, 2),
                row("Devastating Donkeys Reserves", 2, 0, 2, 0, 2),
            ],
        },
        {
            "comment": "teams with equal points are ordered by name alone, "
            "which fails if the number of wins is used to break ties",
            "description": "ties are not broken by wins",
            "property": "tally",
            "input": {
                "rows": [
                    "Courageous Californians;Devastating Donkeys;win",
                    "Allegoric Alaskans;Blithering Badgers;draw",
                    "Courageous Californians;Allegoric Alaskans;loss",
                    "Blithering Badgers;Devastating Donkeys;draw",
                    "Devastating Donkeys;Courageous Californians;win",
                    "Blithering Badgers;Allegoric Alaskans;draw",
                ]
            },
            "expected": [
                HEADER,
                row("Allegoric Alaskans", 3, 1, 2, 0, 5),
                row("Devastating Donkeys", 3, 1, 1, 1, 4),
                row("Blithering Badgers", 3, 0, 3, 0, 3),
                row("Courageous Californians", 3, 1, 0, 2, 3),
            ],
        },
        {
            "comment": "the canonical cases only have two digits in the "
            "points column; here matches played and matches drawn need "
            "two digits as well",
            "description": "every column can hold two digits",
            "property": "tally",
            "input": {
                "rows": ["Blithering Badgers;Allegoric Alaskans;draw"] * 11
                + ["Blithering Badgers;Allegoric Alaskans;loss"] * 10
                + ["Blithering Badgers;Allegoric Alaskans;win"] * 12
            },
            "expected": [
                HEADER,
                row("Blithering Badgers", 33, 12, 11, 10, 47),
                row("Allegoric Alaskans", 33, 10, 11, 12, 41),
            ],
        },
        {
            "comment": "a name of 30 characters fills the first column, "
            "which catches off-by-one errors when padding names",
            "description": "longest team name",
            "property": "tally",
            "input": {
                "rows": [
                    "Extraordinarily Long Team Name;Blithering Badgers;loss",
                ]
            },
            "expected": [
                HEADER,
                row("Blithering Badgers", 1, 1, 0, 0, 3),
                row("Extraordinarily Long Team Name", 1, 0, 0, 1, 0),
            ],
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def lines(strings):
    return "".join(line + "\\n" for line in strings)


def gen_test_case(prop, description, inp, expected, f):
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{lines(inp["rows"])}" }}\n')
    f.write(f'-- output {{ "{lines(expected)}" }}\n\n')


def gen_main(f):
    f.write("def main (rows: []u8): []u8 =\n")
    f.write("  tally rows\n")
