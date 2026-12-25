# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "the letters of each candidate must be counted separately",
            "description": "does not combine letters of adjacent candidates",
            "property": "findAnagrams",
            "input": {"subject": "listen", "candidates": ["lis", "ten", "silent"]},
            "expected": ["silent"],
        },
        {
            "comment": "a candidate can match the subject up to the end of the subject",
            "description": "does not confuse a longer candidate with the subject",
            "property": "findAnagrams",
            "input": {"subject": "stop", "candidates": ["stops", "sto", "pots"]},
            "expected": ["pots"],
        },
        {
            "description": "no candidates",
            "property": "findAnagrams",
            "input": {"subject": "stop", "candidates": []},
            "expected": [],
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case.get("comment")
    return None


def lines(strings):
    return "".join(s + "\\n" for s in strings)


def gen_test_case(prop, description, inp, expected, f):
    subject = inp["subject"]
    candidates = lines(inp["candidates"])
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{subject}" "{candidates}" }}\n')
    f.write(f'-- output {{ "{lines(expected)}" }}\n\n')


def gen_main(f):
    f.write("def main (subject: []u8) (candidates: []u8): []u8 =\n")
    f.write("  find_anagrams subject candidates\n")
