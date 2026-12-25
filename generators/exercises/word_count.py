import json


# The extra cases target corner cases of common solution algorithms.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "there are no words, so both results are empty",
            "description": "empty sentence",
            "property": "count_words",
            "input": {"sentence": ""},
            "expected": {},
        },
        {
            "comment": "a sentence without words, which starts and ends with "
            "an apostrophe that has only one neighbour",
            "description": "only punctuation",
            "property": "count_words",
            "input": {"sentence": "' ... '' ?! '"},
            "expected": {},
        },
        {
            "comment": "a word may have more than one apostrophe inside it, which "
            "catches matching a single optional apostrophe",
            "description": "several apostrophes in a word",
            "property": "count_words",
            "input": {"sentence": "Rock'n'roll isn't rock 'n' roll"},
            "expected": {"rock'n'roll": 1, "isn't": 1, "rock": 1, "n": 1, "roll": 1},
        },
        {
            "comment": "an apostrophe at only one end of a word is not part "
            "of the word, which catches removing quotes only in pairs",
            "description": "apostrophes at one end of a word",
            "property": "count_words",
            "input": {"sentence": "'Tis the dogs' bowl, 'tis the dog's"},
            "expected": {"tis": 2, "the": 2, "dogs": 1, "bowl": 1, "dog's": 1},
        },
        {
            "comment": "words with the same letters in a different order differ, "
            "which catches comparing words by length and a sum or product",
            "description": "anagrams are different words",
            "property": "count_words",
            "input": {"sentence": "listen silent LISTEN enlist silent listen"},
            "expected": {"listen": 3, "silent": 2, "enlist": 1},
        },
        {
            "comment": "@ [ ` { are next to the letters in ASCII, and / : "
            "are next to the digits, which catches an off-by-one error "
            "in a range check",
            "description": "punctuation next to letters and digits in ASCII",
            "property": "count_words",
            "input": {"sentence": "A@Z[a`z{0/9:0"},
            "expected": {"a": 2, "z": 2, "0": 2, "9": 1},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    sentence = inp["sentence"]
    sentence = json.dumps(sentence) if sentence else "empty([0]u8)"
    if expected:
        words = json.dumps("".join(word + "\n" for word in expected))
        counts = "[" + ", ".join(f"{count}i64" for count in expected.values()) + "]"
    else:
        words = "empty([0]u8)"
        counts = "empty([0]i64)"

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- input  {{ {sentence} }}\n")
    f.write(f"-- output {{ {words} {counts} }}\n\n")


def gen_main(f):
    f.write("def main (sentence: []u8): ([]u8, []i64) =\n")
    f.write("  count_words sentence\n")
