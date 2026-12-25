# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "only a number with several digits is barred from "
            "starting with zero; here the one letter word C must be zero",
            "description": "one letter word can be zero",
            "property": "solve",
            "input": {"puzzle": "AB + C + DD == ACC"},
            "expected": {"A": 1, "B": 2, "C": 0, "D": 8},
        },
        {
            "comment": "the sum is too small to fill three digits, so every "
            "candidate has a leading zero in the result, whatever order "
            "the search tries them in",
            "description": "leading zero in the result is invalid",
            "property": "solve",
            "input": {"puzzle": "A + B == CDE"},
            "expected": None,
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    puzzle = inp["puzzle"]
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{puzzle}" }}\n')
    if expected:
        letters = "".join(sorted(expected))
        digits = [expected[letter] for letter in sorted(expected)]
        f.write(f'-- output {{ "{letters}" {digits} }}\n\n')
    else:
        f.write("-- output { empty([0]u8) empty([0]i32) }\n\n")


def gen_main(f):
    f.write("def main (puzzle: []u8): ([]u8, []i32) =\n")
    f.write("  unzip (solve puzzle)\n")
