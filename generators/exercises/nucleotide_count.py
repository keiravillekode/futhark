MAIN = """\
entry test_nucleotide_counts (strand: []u8): [4]i64 =
  nucleotide_counts strand

entry test_tally_u8 [k] (alphabet: [k]u8) (sequence: []u8): [k]i64 =
  tally (==) alphabet sequence

entry test_tally_i32 [k] (alphabet: [k]i32) (sequence: []i32): [k]i64 =
  tally (==) alphabet sequence

entry test_tally_bool [k] (alphabet: [k]bool) (sequence: []bool): [k]i64 =
  tally (==) alphabet sequence

entry test_tally_same_parity [k] (alphabet: [k]i32) (sequence: []i32): [k]i64 =
  tally (\\a b -> (a - b) % 2 == 0) alphabet sequence

entry test_tally_pairs [k] (alphabet: [k][2]i32) (sequence: [][2]i32): [k]i64 =
  tally (\\a b -> a[0] == b[0] && a[1] == b[1]) alphabet sequence
"""


# The extra cases show that `tally` is generic, and target corner cases of
# common solution algorithms.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "the only invalid nucleotide is the last one, "
            "and lies between valid ones in ASCII",
            "description": "strand ending with an invalid nucleotide",
            "property": "nucleotide_counts",
            "input": {"strand": "ACGTB"},
            "expected": {"error": "Invalid nucleotide in strand"},
        },
        {
            "comment": "nucleotides are upper case",
            "description": "strand with lower case letters",
            "property": "nucleotide_counts",
            "input": {"strand": "acgt"},
            "expected": {"error": "Invalid nucleotide in strand"},
        },
        {
            "comment": "counts follow the order of the alphabet, "
            "which need not be sorted",
            "description": "tally with an unsorted alphabet",
            "property": "tally_u8",
            "input": {"alphabet": "TGCA", "sequence": "GATTACA"},
            "expected": [2, 1, 1, 3],
        },
        {
            "comment": "the number of counts is the size of the alphabet",
            "description": "tally with an empty alphabet",
            "property": "tally_u8",
            "input": {"alphabet": "", "sequence": ""},
            "expected": [],
        },
        {
            "comment": "generic: the symbols are integers, which are negative "
            "or too big to be used as indices",
            "description": "tally of integers",
            "property": "tally_i32",
            "input": {
                "alphabet": [1000000, -7, 0],
                "sequence": [-7, 0, -7, 1000000, -7, 0],
            },
            "expected": [1, 3, 2],
        },
        {
            "comment": "generic: an integer that is not in the alphabet",
            "description": "tally of integers with an invalid symbol",
            "property": "tally_i32",
            "input": {"alphabet": [1, 2, 3], "sequence": [1, 2, 3, 4]},
            "expected": {"error": "Invalid symbol in sequence"},
        },
        {
            "comment": "generic: the symbols are booleans",
            "description": "tally of booleans",
            "property": "tally_bool",
            "input": {
                "alphabet": [True, False],
                "sequence": [False, False, True, False],
            },
            "expected": [1, 3],
        },
        {
            "comment": "generic: the given equality decides which symbols "
            "are the same, here those with the same parity",
            "description": "tally with a custom equality",
            "property": "tally_same_parity",
            "input": {"alphabet": [0, 1], "sequence": [7, 10, -3, 5, 22]},
            "expected": [2, 3],
        },
        {
            "comment": "generic: the symbols are arrays, which have no "
            "built-in equality",
            "description": "tally of pairs",
            "property": "tally_pairs",
            "input": {
                "alphabet": [[0, 0], [0, 1], [1, 0]],
                "sequence": [[1, 0], [0, 1], [1, 0], [1, 0]],
            },
            "expected": [0, 1, 3],
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(value, element="i32"):
    if isinstance(value, str):
        return f'"{value}"' if value else "empty([0]u8)"
    if value == []:
        return f"empty([0]{element})"
    return str(value).replace("True", "true").replace("False", "false")


def serialize_counts(counts):
    if counts == []:
        return "empty([0]i64)"
    return "[" + ", ".join(f"{count}i64" for count in counts) + "]"


def gen_test_case(prop, description, inp, expected, f):
    if prop == "nucleotide_counts":
        args = serialize(inp["strand"])
        if "error" not in expected:
            expected = [expected[nucleotide] for nucleotide in "ACGT"]
    else:
        args = serialize(inp["alphabet"]) + " " + serialize(inp["sequence"])

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f"-- input  {{ {args} }}\n")
    if isinstance(expected, dict):
        f.write("-- error: Error*\n\n")
    else:
        f.write(f"-- output {{ {serialize_counts(expected)} }}\n\n")


def gen_main(f):
    f.write(MAIN)
