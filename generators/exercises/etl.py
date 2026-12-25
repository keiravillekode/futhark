# The canonical cases all use integer scores, and run through `main`.
# The extra cases instantiate the generic `transform` at other types, and
# target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "no scores at all: catches solutions that use the first "
            "score as a placeholder",
            "description": "empty legacy data",
            "property": "transform",
            "input": {"legacy": {}},
            "expected": {},
        },
        {
            "comment": "an empty line still belongs to a score: catches "
            "line numbering that skips empty lines",
            "description": "score without letters",
            "property": "transform",
            "input": {"legacy": {"1": ["B"], "2": [], "3": ["A", "C"]}},
            "expected": {"a": 3, "b": 1, "c": 3},
        },
        {
            "comment": "transform is generic: the scores need not be "
            "integers, nor in increasing order",
            "description": "fractional scores",
            "property": "transform_f64",
            "input": {"legacy": {"2.5": ["Q", "Z"], "0.25": ["E"], "1.5": ["K"]}},
            "expected": {"e": 0.25, "k": 1.5, "q": 2.5, "z": 2.5},
        },
        {
            "comment": "transform is generic: the scores need not be numbers",
            "description": "boolean scores",
            "property": "transform_bool",
            "input": {"legacy": {"true": ["U", "E", "A"], "false": ["T", "B"]}},
            "expected": {"a": True, "b": False, "e": True, "t": False, "u": True},
        },
    ]


ENTRY = {
    "transform": ("main", "i32"),
    "transform_f64": ("transform_f64", "f64"),
    "transform_bool": ("transform_bool", "bool"),
}


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(values, element):
    if len(values) == 0:
        return f"empty([0]{element})"
    if element == "bool":
        values = [str(value).lower() for value in values]
    elif element == "f64":
        values = [f"{float(value)}f64" for value in values]
    return "[" + ", ".join(map(str, values)) + "]"


def serialize_string(text):
    if text == "":
        return "empty([0]u8)"
    return f'"{text}"'


def gen_test_case(prop, description, inp, expected, f):
    entry, element = ENTRY[prop]
    legacy = inp["legacy"]
    scores = serialize(list(legacy.keys()), element)
    lines = serialize_string("".join("".join(line) + "\\n" for line in legacy.values()))
    letters = sorted(expected.keys())
    points = serialize([expected[letter] for letter in letters], element)
    letters = serialize_string("".join(letters))

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    if entry != "main":
        f.write(f"-- entry: {entry}\n")
    f.write(f"-- input  {{ {scores} {lines} }}\n")
    f.write(f"-- output {{ {letters} {points} }}\n\n")


def gen_main(f):
    f.write("def main (scores: []i32) (letters: []u8): ([]u8, []i32) =\n")
    f.write("  transform scores letters\n\n")
    f.write("entry transform_f64 (scores: []f64) (letters: []u8): ([]u8, []f64) =\n")
    f.write("  transform scores letters\n\n")
    f.write("entry transform_bool (scores: []bool) (letters: []u8): ([]u8, []bool) =\n")
    f.write("  transform scores letters\n")
