# Entry points cannot be polymorphic, so each one below instantiates a
# function at one element type and ordering.
# Arguments go through `from_array`, as the canonical data gives sets as
# lists in any order, sometimes with duplicates.
MAIN = """\
local def lte_pair (x: [2]i32) (y: [2]i32): bool =
  x[0] < y[0] || (x[0] == y[0] && x[1] <= y[1])

entry test_from_array (elements: []i32): []i32 =
  from_array (i32.<=) elements

entry test_from_array_chars (elements: []u8): []u8 =
  from_array (u8.<=) elements

entry test_from_array_descending (elements: []i32): []i32 =
  from_array (i32.>=) elements

entry test_from_array_pairs (elements: [][2]i32): [][2]i32 =
  from_array lte_pair elements

entry test_empty (set: []i32): bool =
  is_empty (from_array (i32.<=) set)

entry test_contains (set: []i32) (element: i32): bool =
  contains (i32.<=) (from_array (i32.<=) set) element

entry test_contains_pairs (set: [][2]i32) (element: [2]i32): bool =
  contains lte_pair (from_array lte_pair set) element

entry test_subset (set1: []i32) (set2: []i32): bool =
  subset (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_subset_chars (set1: []u8) (set2: []u8): bool =
  subset (u8.<=) (from_array (u8.<=) set1) (from_array (u8.<=) set2)

entry test_disjoint (set1: []i32) (set2: []i32): bool =
  disjoint (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_disjoint_descending (set1: []i32) (set2: []i32): bool =
  disjoint (i32.>=) (from_array (i32.>=) set1) (from_array (i32.>=) set2)

entry test_equal (set1: []i32) (set2: []i32): bool =
  equal (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_equal_floats (set1: []f64) (set2: []f64): bool =
  equal (f64.<=) (from_array (f64.<=) set1) (from_array (f64.<=) set2)

entry test_add (set: []i32) (element: i32): []i32 =
  add (i32.<=) (from_array (i32.<=) set) element

entry test_add_floats (set: []f64) (element: f64): []f64 =
  add (f64.<=) (from_array (f64.<=) set) element

entry test_add_descending (set: []i32) (element: i32): []i32 =
  add (i32.>=) (from_array (i32.>=) set) element

entry test_intersection (set1: []i32) (set2: []i32): []i32 =
  intersection (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_intersection_chars (set1: []u8) (set2: []u8): []u8 =
  intersection (u8.<=) (from_array (u8.<=) set1) (from_array (u8.<=) set2)

entry test_difference (set1: []i32) (set2: []i32): []i32 =
  difference (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_difference_pairs (set1: [][2]i32) (set2: [][2]i32): [][2]i32 =
  difference lte_pair (from_array lte_pair set1) (from_array lte_pair set2)

entry test_union (set1: []i32) (set2: []i32): []i32 =
  union (i32.<=) (from_array (i32.<=) set1) (from_array (i32.<=) set2)

entry test_union_descending (set1: []i32) (set2: []i32): []i32 =
  union (i32.>=) (from_array (i32.>=) set1) (from_array (i32.>=) set2)
"""


# Extra cases give their entry point, and their values as Futhark literals.
def extra(entry, description, comment, values, expected):
    return {
        "description": description,
        "comment": comment,
        "property": entry,
        "input": {"values": values},
        "expected": expected,
    }


def extra_cases():
    return [
        extra(
            "from_array",
            "set from an empty array",
            "the canonical data has no cases for making a set",
            "empty([0]i32)",
            "empty([0]i32)",
        ),
        extra(
            "from_array",
            "set from an array is in ascending order without duplicates",
            "the canonical data has no cases for making a set; "
            "a duplicate comes both next to and apart from its twin",
            "[3, -1, 3, 2, -1, -1]",
            "[-1, 2, 3]",
        ),
        extra(
            "from_array_chars",
            "set of characters",
            "generic: the elements are characters",
            '"mississippi"',
            '"imps"',
        ),
        extra(
            "from_array_descending",
            "set in descending order",
            "generic: the ordering is the one passed in, not the usual one",
            "[2, 9, 4, 9, 1]",
            "[9, 4, 2, 1]",
        ),
        extra(
            "from_array_pairs",
            "set of pairs",
            "generic: the elements are arrays, ordered by first then second "
            "number; pairs that share one number are still different",
            "[[1, 2], [0, 5], [1, 2], [1, 0], [0, 5]]",
            "[[0, 5], [1, 0], [1, 2]]",
        ),
        extra(
            "contains",
            "when the element is between two elements of the set",
            "catches a search of the sorted array that finds where the "
            "element belongs and does not check that it is there",
            "[1, 3, 5] 4",
            "false",
        ),
        extra(
            "contains_pairs",
            "pair is not in the set when only its first number matches",
            "generic: the elements are arrays, and pairs that share one "
            "number are still different",
            "[[1, 2], [3, 4]] [1, 4]",
            "false",
        ),
        extra(
            "subset_chars",
            "set of characters is a subset",
            "generic: the elements are characters",
            '"steel" "telescope"',
            "true",
        ),
        extra(
            "disjoint_descending",
            "sets in descending order are not disjoint if they share an element",
            "generic: the ordering is the one passed in, not the usual one",
            "[9, 8, 1] [1, 0]",
            "false",
        ),
        extra(
            "equal_floats",
            "sets of floating-point numbers are equal",
            "generic: the elements are floating-point numbers",
            "[2.5, -1.0, 0.5] [0.5, 2.5, -1.0, 2.5]",
            "true",
        ),
        extra(
            "add",
            "add an element smaller than all others",
            "the new element goes at the very start: "
            "catches an off-by-one error in finding its place",
            "[2, 4, 6] 1",
            "[1, 2, 4, 6]",
        ),
        extra(
            "add",
            "add an element larger than all others",
            "the new element goes at the very end: "
            "catches an off-by-one error in finding its place",
            "[2, 4, 6] 7",
            "[2, 4, 6, 7]",
        ),
        extra(
            "add_floats",
            "add to set of floating-point numbers",
            "generic: the elements are floating-point numbers",
            "[0.5, 2.5] 1.25",
            "[0.5, 1.25, 2.5]",
        ),
        extra(
            "add_descending",
            "add to set in descending order",
            "generic: the ordering is the one passed in, not the usual one",
            "[9, 5, 1] 7",
            "[9, 7, 5, 1]",
        ),
        extra(
            "intersection_chars",
            "intersection of sets of characters",
            "generic: the elements are characters",
            '"futhark" "haskell"',
            '"ahk"',
        ),
        extra(
            "difference_pairs",
            "difference of sets of pairs",
            "generic: the elements are arrays",
            "[[1, 2], [3, 4], [5, 6]] [[3, 4], [1, 3]]",
            "[[1, 2], [5, 6]]",
        ),
        extra(
            "union",
            "union of sets where one has elements both below and above the other",
            "catches a merge of the two sorted arrays that stops when one of "
            "them runs out, and a union that only appends",
            "[5, 6, 7] [1, 6, 9, 10]",
            "[1, 5, 6, 7, 9, 10]",
        ),
        extra(
            "union_descending",
            "union of sets in descending order",
            "generic: the ordering is the one passed in, not the usual one",
            "[8, 3] [9, 3, 1]",
            "[9, 8, 3, 1]",
        ),
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(value):
    if value == []:
        return "empty([0]i32)"
    if isinstance(value, bool):
        return str(value).lower()
    return str(value)


def gen_test_case(prop, description, inp, expected, f):
    if "values" in inp:
        values = inp["values"]
    else:
        values = " ".join(serialize(value) for value in inp.values())
        if isinstance(expected, list):
            # The set is returned in ascending order.
            expected = sorted(set(expected))
        expected = serialize(expected)
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f"-- input  {{ {values} }}\n")
    f.write(f"-- output {{ {expected} }}\n\n")


def gen_main(f):
    f.write(MAIN)
