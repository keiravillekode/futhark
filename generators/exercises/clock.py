# The extra cases target overflow, a corner case of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "converting the hours to minutes before reducing them "
            "overflows a 32-bit integer",
            "description": "hours too large to convert to minutes",
            "property": "create",
            "input": {"hour": 100000000, "minute": 0},
            "expected": "16:00",
        },
        {
            "comment": "adding the hours to the minutes before reducing them "
            "overflows a 32-bit integer",
            "description": "largest possible minutes",
            "property": "create",
            "input": {"hour": 23, "minute": 2147483647},
            "expected": "01:07",
        },
        {
            "comment": "adding before reducing the minutes overflows a 32-bit integer",
            "description": "add the largest possible minutes",
            "property": "add",
            "input": {"hour": 23, "minute": 59, "value": 2147483647},
            "expected": "02:06",
        },
        {
            "comment": "the smallest 32-bit integer cannot be negated, "
            "so subtracting is not always adding the negation",
            "description": "subtract the smallest possible minutes",
            "property": "subtract",
            "input": {"hour": 0, "minute": 0, "value": -2147483648},
            "expected": "02:08",
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    if prop == "equal":
        clocks = [inp["clock1"], inp["clock2"]]
        values = " ".join(f"{c['hour']} {c['minute']}" for c in clocks)
        f.write(f"-- input  {{ {values} }}\n")
        f.write(f"-- output {{ {str(expected).lower()} }}\n\n")
        return
    values = f"{inp['hour']} {inp['minute']}"
    if prop != "create":
        values += f" {inp['value']}"
    f.write(f"-- input  {{ {values} }}\n")
    f.write(f'-- output {{ "{expected}" }}\n\n')


MAIN = """\
entry test_create (hour: i32) (minute: i32): []u8 =
  to_string (create hour minute)

entry test_add (hour: i32) (minute: i32) (minutes: i32): []u8 =
  to_string (add (create hour minute) minutes)

entry test_subtract (hour: i32) (minute: i32) (minutes: i32): []u8 =
  to_string (subtract (create hour minute) minutes)

entry test_equal (hour1: i32) (minute1: i32) (hour2: i32) (minute2: i32): bool =
  equal (create hour1 minute1) (create hour2 minute2)
"""


def gen_main(f):
    f.write(MAIN)
