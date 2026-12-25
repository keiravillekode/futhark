COLORS = [
    "black",
    "brown",
    "red",
    "orange",
    "yellow",
    "green",
    "blue",
    "violet",
    "grey",
    "white",
    "gold",
    "silver",
]


# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "gold is not a tolerance in any other test",
            "description": "Yellow, violet, red and gold",
            "property": "label_decoder",
            "input": {"colors": ["yellow", "violet", "red", "gold"]},
            "expected": {"value": 4.7, "unit": "kiloohms", "tolerance": "±5%"},
        },
        {
            "comment": "silver is not a tolerance in any other test",
            "description": "Red, red, black and silver",
            "property": "label_decoder",
            "input": {"colors": ["red", "red", "black", "silver"]},
            "expected": {"value": 22, "unit": "ohms", "tolerance": "±10%"},
        },
        {
            "comment": "the zeros of a whole number stay: catches removing "
            "trailing zeros without checking they follow a decimal point",
            "description": "Brown, black, yellow and brown",
            "property": "label_decoder",
            "input": {"colors": ["brown", "black", "yellow", "brown"]},
            "expected": {"value": 100, "unit": "kiloohms", "tolerance": "±1%"},
        },
        {
            "comment": "leading black bands: catches assembling the value from "
            "the digits of the bands as characters",
            "description": "Black, black, red, orange and green",
            "property": "label_decoder",
            "input": {"colors": ["black", "black", "red", "orange", "green"]},
            "expected": {"value": 2, "unit": "kiloohms", "tolerance": "±0.5%"},
        },
        {
            "comment": "zero ohms from several bands: catches formatting "
            "zero as an empty string, and counting digits with a logarithm",
            "description": "Black, black, white and violet",
            "property": "label_decoder",
            "input": {"colors": ["black", "black", "white", "violet"]},
            "expected": {"value": 0, "unit": "ohms", "tolerance": "±0.1%"},
        },
        {
            "comment": "the largest resistance does not fit in 32 bits, "
            "and megaohms is the largest unit",
            "description": "White, white, white, white and grey",
            "property": "label_decoder",
            "input": {"colors": ["white", "white", "white", "white", "grey"]},
            "expected": {"value": 999000, "unit": "megaohms", "tolerance": "±0.05%"},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    colors = "".join(color + "\\n" for color in inp["colors"])
    label = f"{expected['value']} {expected['unit']}"
    if "tolerance" in expected:
        label += f" {expected['tolerance']}"

    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{colors}" }}\n')
    f.write(f'-- output {{ "{label}" }}\n\n')


def gen_main(f):
    f.write("local def same [m] [n] (first: [m]u8) (second: [n]u8): bool =\n")
    f.write("  m == n && and (map2 (==) first (second :> [m]u8))\n\n")
    f.write("local def color_named (text: []u8): color =\n")
    for color in COLORS[:-1]:
        f.write(f'  if same text "{color}" then #{color} else\n')
    f.write(f'  assert (same text "{COLORS[-1]}") #{COLORS[-1]}\n\n')
    f.write("def main [n] (colors: [n]u8): []u8 =\n")
    f.write("  let ends = filter (\\i -> colors[i] == '\\n') (iota n)\n")
    f.write("  let starts = map (\\end -> end + 1) (rotate (-1) ends) with [0] = 0\n")
    f.write("  in label (map2 (\\start end -> color_named colors[start:end]) starts ends)\n")
