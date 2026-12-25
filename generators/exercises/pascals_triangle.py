from math import comb

MAIN = """\
entry test_rows (count: i64): [count][count]i64 =
  rows count

entry test_last_row (count: i64): [count]i64 =
  (rows count)[count - 1]
"""

# The largest number of rows whose numbers all fit in an i64.
MAX_ROWS = 67


def last_row(count):
    return [comb(count - 1, k) for k in range(count)]


# The large triangle is checked by its last row only, to keep the
# expected output readable.
def extra_cases():
    return [
        {
            "comment": "the largest triangle that fits in an i64, where the "
            "middle of the last row is over 7 * 10**18: catches computing a "
            "number from factorials or by multiplying before dividing, which "
            "overflow, and 32-bit or floating-point arithmetic",
            "description": f"last of {MAX_ROWS} rows",
            "property": "last_row",
            "input": {"count": MAX_ROWS},
            "expected": last_row(MAX_ROWS),
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(values):
    return "[" + ", ".join(f"{value}i64" for value in values) + "]"


def gen_test_case(prop, description, inp, expected, f):
    count = inp["count"]
    if prop == "rows":
        if count == 0:
            expected = "empty([0][0]i64)"
        else:
            # Pad each row with zeros to make a square.
            padded = [row + [0] * (count - len(row)) for row in expected]
            expected = "[" + ",\n--          ".join(map(serialize, padded)) + "]"
    else:
        expected = serialize(expected)
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f"-- input  {{ {count}i64 }}\n")
    f.write(f"-- output {{ {expected} }}\n\n")


def gen_main(f):
    f.write(MAIN)
