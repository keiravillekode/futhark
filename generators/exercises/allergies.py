ALLERGENS = [
    "eggs",
    "peanuts",
    "shellfish",
    "strawberries",
    "tomatoes",
    "chocolate",
    "pollen",
    "cats",
]


# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "256 is an unlisted allergen: catches testing for "
            "the highest listed allergen with score >= 128",
            "description": "testing for cats allergy -> allergic only to "
            "an unlisted allergen",
            "property": "allergic_to",
            "input": {"item": "cats", "score": 256},
            "expected": False,
        },
        {
            "comment": "the largest i64: catches solutions that overflow "
            "while doubling a power of two until it exceeds the score",
            "description": "list when: -> largest possible score",
            "property": "list",
            "input": {"score": 9223372036854775807},
            "expected": ALLERGENS,
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    score = inp["score"]
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    if prop == "allergic_to":
        item = inp["item"]
        f.write(f'-- input  {{ "{item}" {score}i64 }}\n')
        f.write(f"-- output {{ {str(expected).lower()} }}\n\n")
    else:
        names = "".join(name + "\\n" for name in expected)
        names = f'"{names}"' if names else "empty([0]u8)"
        f.write(f"-- input  {{ {score}i64 }}\n")
        f.write(f"-- output {{ {names} }}\n\n")


def gen_main(f):
    f.write("local def name (item: allergen): []u8 =\n")
    f.write("  match item\n")
    for allergen in ALLERGENS:
        f.write(f'    case #{allergen} -> "{allergen}"\n')
    f.write("\n")
    f.write("local def same [m] [n] (first: [m]u8) (second: [n]u8): bool =\n")
    f.write("  m == n && and (map2 (==) first (second :> [m]u8))\n\n")
    f.write("local def allergen_named (text: []u8): allergen =\n")
    for allergen in ALLERGENS[:-1]:
        f.write(f'  if same text "{allergen}" then #{allergen} else\n')
    f.write(f'  assert (same text "{ALLERGENS[-1]}") #{ALLERGENS[-1]}\n\n')
    f.write("entry test_allergic_to (item: []u8) (score: i64): bool =\n")
    f.write("  allergic_to (allergen_named item) score\n\n")
    f.write("entry test_list (score: i64): []u8 =\n")
    f.write("  loop names = [] for item in list score do\n")
    f.write('    names ++ name item ++ "\\n"\n')
