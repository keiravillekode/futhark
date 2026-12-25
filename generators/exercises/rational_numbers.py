# The canonical cases are run with `i32` numerators and denominators.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    generic = "the module also works for i64, with values too big for i32"
    return [
        {
            "comment": "zero has no sign to move, "
            "but the denominator must still become positive",
            "description": "Reduce zero with a negative denominator",
            "property": "reduce",
            "input": {"r": [0, -6]},
            "expected": [0, 1],
        },
        {
            "comment": "two minus signs cancel; the canonical data only tests "
            "this through abs, which hides the sign of the result",
            "description": "Reduce a rational number with a negative "
            "numerator and denominator to lowest terms",
            "property": "reduce",
            "input": {"r": [-4, -6]},
            "expected": [2, 3],
        },
        {
            "comment": "the product of the denominators overflows i32, "
            "but their least common multiple does not",
            "description": "Add two rational numbers with a large "
            "common denominator",
            "property": "add",
            "input": {"r1": [1, 100000], "r2": [1, 100000]},
            "expected": [1, 50000],
        },
        {
            "comment": "the product of the denominators overflows i32, "
            "but their least common multiple does not",
            "description": "Subtract two rational numbers with large "
            "denominators that share a factor",
            "property": "sub",
            "input": {"r1": [1, 60000], "r2": [1, 90000]},
            "expected": [1, 180000],
        },
        {
            "comment": "the product of the numerators overflows i32, "
            "unless common factors are cancelled before multiplying",
            "description": "Multiply two rational numbers with large "
            "factors that cancel",
            "property": "mul",
            "input": {"r1": [1000000000, 3], "r2": [9, 1000000000]},
            "expected": [3, 1],
        },
        {
            "comment": "the product of the numerators overflows i32, "
            "unless common factors are cancelled before multiplying",
            "description": "Divide two rational numbers with large "
            "factors that cancel",
            "property": "div",
            "input": {"r1": [1000000000, 3], "r2": [-1000000000, 7]},
            "expected": [-7, 3],
        },
        {
            "comment": generic,
            "description": "Reduce an i64 rational number to lowest terms",
            "property": "reduce",
            "input": {"r": [6000000000, -9000000000], "type": "i64"},
            "expected": [-2, 3],
        },
        {
            "comment": generic,
            "description": "Add two i64 rational numbers",
            "property": "add",
            "input": {
                "r1": [1, 6000000000],
                "r2": [1, 3],
                "type": "i64",
            },
            "expected": [666666667, 2000000000],
        },
        {
            "comment": generic,
            "description": "Multiply two i64 rational numbers",
            "property": "mul",
            "input": {
                "r1": [5000000000, 3],
                "r2": [-9, 10000000000],
                "type": "i64",
            },
            "expected": [-3, 2],
        },
        {
            "comment": generic,
            "description": "Raise an i64 rational number to a negative "
            "integer power",
            "property": "exprational",
            "input": {"r": [-2, 3], "n": -35, "type": "i64"},
            "expected": [-50031545098999707, 34359738368],
        },
        {
            "comment": generic,
            "description": "Raise a real number to an i64 rational number",
            "property": "expreal",
            "input": {"x": 32, "r": [8000000000, 10000000000], "type": "i64"},
            "expected": 16.0,
        },
    ]


BINARY = ["add", "sub", "mul", "div"]
UNARY = ["abs", "reduce"]
TYPES = ["i32", "i64"]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    t = inp.get("type", "i32")

    def rational(r):
        return f"{r[0]}{t} {r[1]}{t}"

    if prop in BINARY:
        args = f"{rational(inp['r1'])} {rational(inp['r2'])}"
    elif prop in UNARY:
        args = rational(inp["r"])
    elif prop == "exprational":
        args = f"{rational(inp['r'])} {inp['n']}{t}"
    else:
        args = f"{float(inp['x'])}f64 {rational(inp['r'])}"
    if prop == "expreal":
        result = f"{expected}f64"
    else:
        result = rational(expected)

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: {prop}_{t}\n")
    f.write(f"-- input  {{ {args} }}\n")
    f.write(f"-- output {{ {result} }}\n\n")


def gen_main(f):
    for t in TYPES:
        f.write(f"module rational_{t} = mk_rational {t}\n")
    for t in TYPES:
        for prop in BINARY:
            params = " ".join(f"({name}: {t})" for name in "abcd")
            f.write(f"\nentry {prop}_{t} {params}: ({t}, {t}) =\n")
            f.write(f"  rational_{t}.{prop} (a, b) (c, d)\n")
        for prop in UNARY:
            f.write(f"\nentry {prop}_{t} (a: {t}) (b: {t}): ({t}, {t}) =\n")
            f.write(f"  rational_{t}.{prop} (a, b)\n")
        f.write(f"\nentry exprational_{t} (a: {t}) (b: {t}) (n: {t})")
        f.write(f": ({t}, {t}) =\n")
        f.write(f"  rational_{t}.exprational (a, b) n\n")
        f.write(f"\nentry expreal_{t} (x: f64) (a: {t}) (b: {t}): f64 =\n")
        f.write(f"  rational_{t}.expreal x (a, b)\n")
