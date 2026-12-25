# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "two pairs share the smallest product; "
            "no other smallest case has more than one pair",
            "description": "find the smallest palindrome with two pairs of factors",
            "property": "smallest",
            "input": {"min": 12, "max": 600},
            "expected": {"value": 252, "factors": [[12, 21], [14, 18]]},
        },
        {
            "comment": "the products of five digit factors do not fit in 32 bits",
            "description": "find the smallest palindrome from five digit factors",
            "property": "smallest",
            "input": {"min": 99000, "max": 99999},
            "expected": {"value": 9827337289, "factors": [[99013, 99253]]},
        },
        {
            "comment": "the products of five digit factors do not fit in 32 bits",
            "description": "find the largest palindrome from five digit factors",
            "property": "largest",
            "input": {"min": 99000, "max": 99999},
            "expected": {"value": 9966006699, "factors": [[99681, 99979]]},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(factors):
    if factors == []:
        return "empty([0][2]i64)"
    pairs = [f"[{a}i64, {b}i64]" for a, b in sorted(factors)]
    return "[" + ", ".join(pairs) + "]"


def gen_test_case(prop, description, inp, expected, f):
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f'-- input  {{ {inp["min"]}i64 {inp["max"]}i64 }}\n')
    if "error" in expected:
        f.write("-- error: Error*\n\n")
    else:
        value = expected["value"] or 0
        factors = serialize(expected["factors"])
        f.write(f"-- output {{ {value}i64 {factors} }}\n\n")


def gen_main(f):
    f.write("entry test_smallest (min: i64) (max: i64): (i64, [][2]i64) =\n")
    f.write("  smallest min max\n\n")
    f.write("entry test_largest (min: i64) (max: i64): (i64, [][2]i64) =\n")
    f.write("  largest min max\n")
