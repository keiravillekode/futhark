import math

# The canonical cases are run with `f64` components.
# The extra cases run the same module with `f32` components,
# to check that it works for any type of real number.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    generic = "the module also works when the components are f32"
    return [
        {
            "comment": generic,
            "description": "Multiply numbers with f32 components",
            "property": "mul",
            "input": {"z1": [1.5, -2], "z2": [-0.5, 4], "type": "f32"},
            "expected": [7.25, 7],
        },
        {
            "comment": generic,
            "description": "Divide numbers with f32 components",
            "property": "div",
            "input": {"z1": [7.25, 7], "z2": [-0.5, 4], "type": "f32"},
            "expected": [1.5, -2],
        },
        {
            "comment": generic,
            "description": "Absolute value of a number with f32 components",
            "property": "abs",
            "input": {"z": [-8, 15], "type": "f32"},
            "expected": 17,
        },
        {
            "comment": generic,
            "description": "Exponential of a number with f32 components",
            "property": "exp",
            "input": {"z": ["ln(2)", "pi/2"], "type": "f32"},
            "expected": [0, 2],
        },
    ]


CONSTANTS = {
    "pi": math.pi,
    "pi/2": math.pi / 2,
    "pi/4": math.pi / 4,
    "e": math.e,
    "ln(2)": math.log(2),
    "ln(2)/2": math.log(2) / 2,
}

UNARY = ["real", "imaginary", "abs", "conjugate", "exp"]
BINARY = ["add", "sub", "mul", "div"]
REAL_RESULT = ["real", "imaginary", "abs"]
TYPES = ["f64", "f32"]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def real(value, t):
    value = float(CONSTANTS.get(value, value))
    return f"{value}{t}"


# A real number x is the complex number x + 0i.
def cplx(value, t):
    if not isinstance(value, list):
        value = [value, 0]
    return f"{real(value[0], t)} {real(value[1], t)}"


def gen_test_case(prop, description, inp, expected, f):
    t = inp.get("type", "f64")
    if prop in UNARY:
        args = cplx(inp["z"], t)
    else:
        args = f"{cplx(inp['z1'], t)} {cplx(inp['z2'], t)}"
    if prop in REAL_RESULT:
        result = real(expected, t)
    else:
        result = cplx(expected, t)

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
        f.write(f"module complex_{t} = mk_complex {t}\n")
    for t in TYPES:
        for prop in UNARY:
            result = t if prop in REAL_RESULT else f"({t}, {t})"
            f.write(f"\nentry {prop}_{t} (a: {t}) (b: {t}): {result} =\n")
            f.write(f"  complex_{t}.{prop} (a, b)\n")
        for prop in BINARY:
            params = " ".join(f"({name}: {t})" for name in "abcd")
            f.write(f"\nentry {prop}_{t} {params}: ({t}, {t}) =\n")
            f.write(f"  complex_{t}.{prop} (a, b) (c, d)\n")
