MAIN = """\
local def name (o: owner): []u8 =
  match o
    case #black -> "BLACK"
    case #white -> "WHITE"
    case #none  -> "NONE"

-- The [x, y] coordinates of the marked intersections, in ascending order.
local def coordinates [m] [n] (marked: [m][n]bool): [][2]i32 =
  tabulate_2d n m (\\x y -> (x, y))
  |> flatten
  |> filter (\\(x, y) -> marked[y, x])
  |> map (\\(x, y) -> [i32.i64 x, i32.i64 y])

entry test_territory (board: [][]u8) (x: i32) (y: i32): ([]u8, [][2]i32) =
  let (owner, marked) = territory board (i64.i32 x) (i64.i32 y)
  in (name owner, coordinates marked)

entry test_territories (board: [][]u8): ([][2]i32, [][2]i32, [][2]i32) =
  let result = territories board
  in (coordinates result.black, coordinates result.white, coordinates result.none)
"""

SNAKE = [
    "     ",
    "BBBB ",
    "     ",
    " BBBB",
    "    W",
]


# The extra cases target corner cases of common flood fill algorithms.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "the board is wider than it is tall, "
            "so x and y must not be swapped when indexing",
            "description": "Territory on a rectangular board",
            "property": "territory",
            "input": {"board": [" BW ", " BW "], "x": 3, "y": 1},
            "expected": {"owner": "WHITE", "territory": [[3, 0], [3, 1]]},
        },
        {
            "comment": "the territory winds left and upwards as well as right "
            "and downwards, which defeats a single sweep over the board, "
            "and its only white stone is far from the starting point",
            "description": "Winding territory",
            "property": "territory",
            "input": {"board": SNAKE, "x": 0, "y": 0},
            "expected": {
                "owner": "NONE",
                "territory": sorted(
                    [x, y]
                    for y, row in enumerate(SNAKE)
                    for x, c in enumerate(row)
                    if c == " "
                ),
            },
        },
        {
            "comment": "several regions of each kind on one board: "
            "the owner of one region must not leak into another",
            "description": "Territories of every kind on 5x5 board",
            "property": "territories",
            "input": {
                "board": [
                    "  B  ",
                    " B B ",
                    "B W B",
                    " W W ",
                    "  W  ",
                ]
            },
            "expected": {
                "territoryBlack": [[0, 0], [0, 1], [1, 0], [3, 0], [4, 0], [4, 1]],
                "territoryWhite": [[2, 3]],
                "territoryNone": [
                    [0, 3],
                    [0, 4],
                    [1, 2],
                    [1, 4],
                    [2, 1],
                    [3, 2],
                    [3, 4],
                    [4, 3],
                    [4, 4],
                ],
            },
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(values):
    if values == []:
        return "empty([0][2]i32)"
    return str(values)


def gen_test_case(prop, description, inp, expected, f):
    board = str(inp["board"]).replace("'", '"')
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    if prop == "territory":
        f.write(f"-- input  {{ {board} {inp['x']} {inp['y']} }}\n")
        if "error" in expected:
            f.write("-- error: Error*\n\n")
        else:
            owner = expected["owner"]
            territory = serialize(expected["territory"])
            f.write(f'-- output {{ "{owner}" {territory} }}\n\n')
    else:
        black = serialize(expected["territoryBlack"])
        white = serialize(expected["territoryWhite"])
        none = serialize(expected["territoryNone"])
        f.write(f"-- input  {{ {board} }}\n")
        f.write(f"-- output {{ {black} {white} {none} }}\n\n")


def gen_main(f):
    f.write(MAIN)
