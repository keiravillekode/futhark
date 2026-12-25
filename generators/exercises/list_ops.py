# Entry points cannot be polymorphic, so each one below instantiates an
# operation at one element type, and where needed with one function argument.
MAIN = """\
entry test_append (xs: []i32) (ys: []i32): []i32 =
  list_append xs ys

entry test_append_chars (xs: []u8) (ys: []u8): []u8 =
  list_append xs ys

entry test_append_rows (xs: [][2]i32) (ys: [][2]i32): [][2]i32 =
  list_append xs ys

entry test_concat (xss: [][]i32): []i32 =
  list_concat xss

entry test_concat_chars (xss: [][]u8): []u8 =
  list_concat xss

entry test_concat_rows (xsss: [][][]i32): [][]i32 =
  list_concat xsss

entry test_filter_odd (xs: []i32): []i32 =
  list_filter (\\x -> x % 2 == 1) xs

entry test_filter_uppercase (xs: []u8): []u8 =
  list_filter (\\c -> 'A' <= c && c <= 'Z') xs

entry test_filter_ascending (xs: [][2]i32): [][2]i32 =
  list_filter (\\row -> row[0] < row[1]) xs

entry test_length (xs: []i32): i64 =
  list_length xs

entry test_length_bools (xs: []bool): i64 =
  list_length xs

entry test_length_rows (xs: [][]i32): i64 =
  list_length xs

entry test_map_increment (xs: []i32): []i32 =
  list_map (+ 1) xs

entry test_map_is_negative (xs: []f64): []bool =
  list_map (< 0) xs

entry test_map_first (xs: [][2]i32): []i32 =
  list_map (\\row -> row[0]) xs

entry test_map_twice (xs: []u8): [][2]u8 =
  list_map (\\c -> [c, c]) xs

entry test_foldl_multiply (initial: i32) (xs: []i32): i32 =
  list_foldl (\\acc el -> el * acc) initial xs

entry test_foldl_add (initial: i32) (xs: []i32): i32 =
  list_foldl (\\acc el -> el + acc) initial xs

entry test_foldl_divide (initial: f64) (xs: []f64): f64 =
  list_foldl (\\acc el -> el / acc) initial xs

entry test_foldl_subtract (initial: i32) (xs: []i32): i32 =
  list_foldl (\\acc el -> acc - el) initial xs

entry test_foldl_digits (initial: i64) (xs: []u8): i64 =
  list_foldl (\\acc el -> 10 * acc + i64.u8 (el - '0')) initial xs

entry test_foldr_multiply (initial: i32) (xs: []i32): i32 =
  list_foldr (\\el acc -> el * acc) initial xs

entry test_foldr_add (initial: i32) (xs: []i32): i32 =
  list_foldr (\\el acc -> el + acc) initial xs

entry test_foldr_divide (initial: f64) (xs: []f64): f64 =
  list_foldr (\\el acc -> el / acc) initial xs

entry test_foldr_subtract (initial: i32) (xs: []i32): i32 =
  list_foldr (\\el acc -> el - acc) initial xs

entry test_foldr_digits (initial: i64) (xs: []u8): i64 =
  list_foldr (\\el acc -> 10 * acc + i64.u8 (el - '0')) initial xs

entry test_reverse (xs: []i32): []i32 =
  list_reverse xs

entry test_reverse_chars (xs: []u8): []u8 =
  list_reverse xs

entry test_reverse_rows (xs: [][2]i32): [][2]i32 =
  list_reverse xs
"""

# The function of each canonical case, as part of an entry point name.
FUNCTIONS = {
    "(x) -> x modulo 2 == 1": "odd",
    "(x) -> x + 1": "increment",
    "(acc, el) -> el * acc": "multiply",
    "(acc, el) -> el + acc": "add",
    "(acc, el) -> el / acc": "divide",
}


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
            "append_chars",
            "append strings",
            "generic: the elements are characters",
            '"abc" "de"',
            '"abcde"',
        ),
        extra(
            "append_rows",
            "append lists of pairs",
            "generic: the elements are themselves arrays",
            "[[1, 2]] [[3, 4], [5, 6]]",
            "[[1, 2], [3, 4], [5, 6]]",
        ),
        extra(
            "concat",
            "concatenate lists of equal length",
            "replaces the canonical case, whose lists have different lengths",
            "[[1, 2], [3, 4], [5, 6]]",
            "[1, 2, 3, 4, 5, 6]",
        ),
        extra(
            "concat",
            "concatenate empty lists",
            "there are three lists but no elements: "
            "catches looking at an element to learn about the lists, "
            "and dividing by the length of a list",
            "empty([3][0]i32)",
            "empty([0]i32)",
        ),
        extra(
            "concat_chars",
            "concatenate strings",
            "generic: the elements are characters",
            '["one", "two", "six"]',
            '"onetwosix"',
        ),
        extra(
            "concat_rows",
            "concatenate lists of lists",
            "replaces the canonical case of nested lists, which are not all "
            "the same length; only one level is flattened",
            "[[[1, 2], [3, 4]], [[5, 6], [7, 8]]]",
            "[[1, 2], [3, 4], [5, 6], [7, 8]]",
        ),
        extra(
            "filter_odd",
            "filter list with no values that satisfy the filter function",
            "the result is empty although the list is not: "
            "catches taking a default value from the result",
            "[2, 4, 6]",
            "empty([0]i32)",
        ),
        extra(
            "filter_odd",
            "filter list with negative values",
            "kept values stay in their original order, and -3 % 2 is 1 in "
            "Futhark: catches results that are sorted or have lost their sign",
            "[5, -3, 4, 1, -2]",
            "[5, -3, 1]",
        ),
        extra(
            "filter_uppercase",
            "filter string",
            "generic: the elements are characters",
            '"Hello, World!"',
            '"HW"',
        ),
        extra(
            "filter_ascending",
            "filter list of pairs",
            "generic: the elements are themselves arrays",
            "[[1, 2], [4, 3], [5, 5], [6, 9]]",
            "[[1, 2], [6, 9]]",
        ),
        extra(
            "length_bools",
            "length of list of booleans",
            "generic: the elements are booleans",
            "[true, false, true]",
            "3i64",
        ),
        extra(
            "length_rows",
            "length of list of lists",
            "the length is the number of lists, not the number of their "
            "elements",
            "[[1, 2, 3], [4, 5, 6]]",
            "2i64",
        ),
        extra(
            "length_rows",
            "length of list of empty lists",
            "there are four lists even though there are no elements",
            "empty([4][0]i32)",
            "4i64",
        ),
        extra(
            "map_is_negative",
            "map to a different type",
            "generic: the function turns floating-point numbers into booleans",
            "[1.5, -2.0, 0.0, -0.25]",
            "[false, true, false, true]",
        ),
        extra(
            "map_first",
            "map lists to their first elements",
            "generic: the elements of the argument are arrays",
            "[[1, 2], [3, 4], [5, 6]]",
            "[1, 3, 5]",
        ),
        extra(
            "map_twice",
            "map characters to strings",
            "generic: the elements of the result are arrays",
            '"abc"',
            '["aa", "bb", "cc"]',
        ),
        extra(
            "foldl_subtract",
            "foldl with subtraction",
            "subtraction of integers is neither commutative nor associative: "
            "catches folding from the wrong end or swapping the arguments",
            "10 [1, 2, 3, 4]",
            "0",
        ),
        extra(
            "foldl_digits",
            "foldl with accumulator of a different type",
            "generic: the accumulator is a number and the elements are "
            "characters; the order of the digits shows the direction",
            '0i64 "1234"',
            "1234i64",
        ),
        extra(
            "foldl_digits",
            "foldl empty string",
            "the initial value is the result for an empty list, whatever "
            "the types",
            '7i64 ""',
            "7i64",
        ),
        extra(
            "foldr_subtract",
            "foldr with subtraction",
            "subtraction of integers is neither commutative nor associative: "
            "catches folding from the wrong end or swapping the arguments",
            "10 [1, 2, 3, 4]",
            "8",
        ),
        extra(
            "foldr_digits",
            "foldr with accumulator of a different type",
            "generic: the accumulator is a number and the elements are "
            "characters; the order of the digits shows the direction",
            '0i64 "1234"',
            "4321i64",
        ),
        extra(
            "reverse_chars",
            "reverse string",
            "generic: the elements are characters",
            '"stressed"',
            '"desserts"',
        ),
        extra(
            "reverse_rows",
            "reverse list of lists of equal length",
            "replaces the canonical case, whose lists have different lengths; "
            "the lists themselves are not reversed",
            "[[1, 2], [3, 4], [5, 6]]",
            "[[5, 6], [3, 4], [1, 2]]",
        ),
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def serialize(value, element="i32"):
    if isinstance(value, list):
        if value == []:
            return f"empty([0]{element})"
        return "[" + ", ".join(serialize(v, element) for v in value) + "]"
    if element == "f64":
        return f"{float(value)}"
    return str(value)


def canonical(prop, inp, expected):
    if prop == "append":
        values = [serialize(inp["list1"]), serialize(inp["list2"])]
        return prop, values, serialize(expected)
    if prop == "concat":
        lists = inp["lists"]
        values = [serialize(lists) if lists else "empty([0][0]i32)"]
        return prop, values, serialize(expected)
    if prop == "length":
        return prop, [serialize(inp["list"])], f"{expected}i64"
    if prop == "reverse":
        return prop, [serialize(inp["list"])], serialize(expected)
    function = FUNCTIONS[inp["function"]]
    entry = f"{prop}_{function}"
    if prop in ["filter", "map"]:
        return entry, [serialize(inp["list"])], serialize(expected)
    # The canonical division cases need fractions.
    element = "f64" if function == "divide" else "i32"
    values = [serialize(inp["initial"], element), serialize(inp["list"], element)]
    return entry, values, serialize(expected, element)


def gen_test_case(prop, description, inp, expected, f):
    if "values" in inp:
        entry, values = prop, inp["values"]
    else:
        # Canonical descriptions such as "empty list" are shared by several
        # operations, so the operation is added to tell the tests apart.
        description = f"{prop} {description}"
        entry, values, expected = canonical(prop, inp, expected)
        values = " ".join(values)
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{entry}\n")
    f.write(f"-- input  {{ {values} }}\n")
    f.write(f"-- output {{ {expected} }}\n\n")


def gen_main(f):
    f.write(MAIN)
