# Each "comment" is written above the test in test.fut.
def extra_cases():
    def prism(id, x, y, angle):
        return {"id": id, "x": x, "y": y, "angle": angle}

    return [
        {
            "comment": "every canonical case starts at the origin, "
            "so it cannot tell whether the start position is used",
            "description": "start away from the origin",
            "property": "findSequence",
            "input": {
                "start": {"x": 5, "y": -5, "angle": 90},
                "prisms": [
                    prism(1, 10, 0, 0),
                    prism(2, 5, 0, -90),
                    prism(3, 0, 10, 0),
                    prism(4, 15, 0, 0),
                ],
            },
            "expected": {"sequence": [2, 1, 4]},
        },
        {
            "comment": "the nearest prism on the beam is hit first, "
            "not the first one in the list",
            "description": "prisms on one line listed out of order",
            "property": "findSequence",
            "input": {
                "start": {"x": 0, "y": 0, "angle": 0},
                "prisms": [
                    prism(1, 30, 0, 0),
                    prism(2, 10, 0, 0),
                    prism(3, 20, 0, 0),
                ],
            },
            "expected": {"sequence": [2, 3, 1]},
        },
        {
            "comment": "find_sequence works for any type of id, here u8",
            "description": "prisms identified by letters",
            "property": "findSequence",
            "input": {
                "start": {"x": 0, "y": 0, "angle": 0},
                "prisms": [
                    prism("c", 30, 10, 45),
                    prism("a", 10, 10, -90),
                    prism("b", 10, 0, 90),
                    prism("d", 20, 0, 0),
                ],
            },
            "expected": {"sequence": ["b", "a", "c"]},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def reals(values):
    if not values:
        return "empty([0]f64)"
    return "[" + ", ".join(f"{float(value)}f64" for value in values) + "]"


def ids(values, letters):
    if letters:
        return '"' + "".join(values) + '"'
    if not values:
        return "empty([0]i32)"
    return "[" + ", ".join(str(value) for value in values) + "]"


def gen_test_case(prop, description, inp, expected, f):
    start = inp["start"]
    prisms = inp["prisms"]
    letters = any(isinstance(prism["id"], str) for prism in prisms)

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    if letters:
        f.write("-- entry: letters\n")
    f.write("-- input  {")
    for key in ["x", "y", "angle"]:
        f.write(f" {float(start[key])}f64")
    f.write(f" {ids([prism['id'] for prism in prisms], letters)}")
    for key in ["x", "y", "angle"]:
        f.write(f" {reals([prism[key] for prism in prisms])}")
    f.write(" }\n")
    f.write(f"-- output {{ {ids(expected['sequence'], letters)} }}\n\n")


MAIN = """\
local def sequence [n] 'id
                   (x: f64) (y: f64) (angle: f64)
                   (ids: [n]id) (xs: [n]f64) (ys: [n]f64) (angles: [n]f64): []id =
  let prisms = map4 (\\id x y angle -> {id, x, y, angle}) ids xs ys angles
  in find_sequence {x, y, angle} prisms

def main [n]
         (x: f64) (y: f64) (angle: f64)
         (ids: [n]i32) (xs: [n]f64) (ys: [n]f64) (angles: [n]f64): []i32 =
  sequence x y angle ids xs ys angles

entry letters [n]
              (x: f64) (y: f64) (angle: f64)
              (ids: [n]u8) (xs: [n]f64) (ys: [n]f64) (angles: [n]f64): []u8 =
  sequence x y angle ids xs ys angles
"""


def gen_main(f):
    f.write(MAIN)
