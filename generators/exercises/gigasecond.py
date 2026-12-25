# The extra cases target corner cases of common date algorithms.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "2100 is not a leap year, unlike 2000",
            "description": "crosses a century that is not a leap year",
            "property": "add",
            "input": {"moment": "2070-01-01"},
            "expected": "2101-09-10T01:46:40",
        },
        {
            "comment": "the result is the extra day of a leap year",
            "description": "arrives on a leap day",
            "property": "add",
            "input": {"moment": "1992-06-22T10:13:20"},
            "expected": "2024-02-29T12:00:00",
        },
        {
            "comment": "moments before 1970 have a negative Unix time, "
            "where rounding towards zero gives the wrong day",
            "description": "starts and ends before 1970",
            "property": "add",
            "input": {"moment": "1930-03-01T00:00:01"},
            "expected": "1961-11-07T01:46:41",
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    moment = inp["moment"]
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{moment}" }}\n')
    f.write(f'-- output {{ "{expected}" }}\n\n')


def gen_main(f):
    f.write("def main (moment: []u8): []u8 =\n")
    f.write("  add moment\n")
