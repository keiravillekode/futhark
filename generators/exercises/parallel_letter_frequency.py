import json


# The extra cases target corner cases of common solution algorithms.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "an off-by-one error in a range check would lose "
            "a or z, or count their neighbours in ASCII",
            "description": "first and last letters and the characters around them",
            "property": "calculate_frequencies",
            "input": {"texts": ["@AZ[", "`az{"]},
            "expected": {"a": 2, "z": 2},
        },
        {
            "comment": "the bytes of non-ASCII characters are 128 or more, "
            "and must not be mistaken for letters, for example by "
            "folding case with a bit mask such as 0x5f",
            "description": "ignore non-ASCII characters",
            "property": "calculate_frequencies",
            "input": {"texts": ["本", "φ", "ほ", "ø", "É", "ÿ"]},
            "expected": {},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize_texts(texts):
    if texts == []:
        return "empty([0][0]u8)"
    # Rows are padded to the same number of bytes.
    width = max(len(text.encode()) for text in texts)
    if width == 0:
        return f"empty([{len(texts)}][0]u8)"
    rows = [text + " " * (width - len(text.encode())) for text in texts]
    return "[" + ", ".join(json.dumps(row, ensure_ascii=False) for row in rows) + "]"


def gen_test_case(prop, description, inp, expected, f):
    texts = serialize_texts(inp["texts"])
    counts = [expected.get(chr(ord("a") + i), 0) for i in range(26)]
    assert sum(counts) == sum(expected.values())
    counts = ", ".join(f"{count}i64" for count in counts)

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- input  {{ {texts} }}\n")
    f.write(f"-- output {{ [{counts}] }}\n\n")


def gen_main(f):
    f.write("def main [m] [n] (texts: [m][n]u8): [26]i64 =\n")
    f.write("  calculate_frequencies texts\n")
