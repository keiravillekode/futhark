# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "the canonical tie has its winners next to each other "
            "at the end; here a losing hand must be dropped from between them",
            "description": "tied winners keep their order around a losing hand",
            "property": "bestHands",
            "input": {
                "hands": ["3S 4S 5D 6H JH", "4D 5S 6S 8D 3C", "3H 4H 5C 6C JD"]
            },
            "expected": ["3S 4S 5D 6H JH", "3H 4H 5C 6C JD"],
        },
        {
            "comment": "the pair is compared before the other cards, "
            "which fails if the highest card of the hand is compared first",
            "description": "higher pair beats lower pair with higher kicker",
            "property": "bestHands",
            "input": {"hands": ["3S 3H AD 7C 9S", "4S 4H KD 7D 9C"]},
            "expected": ["4S 4H KD 7D 9C"],
        },
        {
            "comment": "the pairs are compared before the remaining card, "
            "which fails if the highest card of the hand is compared first",
            "description": "higher two pairs beat lower two pairs with higher kicker",
            "property": "bestHands",
            "input": {"hands": ["3S 3H 2D 2C AS", "4S 4H 2S 2H 5D"]},
            "expected": ["4S 4H 2S 2H 5D"],
        },
        {
            "comment": "the triplet is compared before the other cards, "
            "which fails if the highest card of the hand is compared first",
            "description": "higher triplet beats lower triplet with higher kickers",
            "property": "bestHands",
            "input": {"hands": ["5S 5H 5D KC QS", "6S 6H 6D 2C 3S"]},
            "expected": ["6S 6H 6D 2C 3S"],
        },
        {
            "comment": "the highest and lowest cards of the first hand are "
            "four apart, but a pair leaves a gap, which fails if that "
            "difference alone is taken to mean a straight",
            "description": "a pair between cards four apart is not a straight",
            "property": "bestHands",
            "input": {"hands": ["3S 4D 4H 6C 7S", "2S 2H 2D 9C KS"]},
            "expected": ["2S 2H 2D 9C KS"],
        },
        {
            "comment": "an ace is only low in the straight A 2 3 4 5, "
            "which fails if an ace is low whenever the hand has low cards",
            "description": "an ace beside low cards is still high without a straight",
            "property": "bestHands",
            "input": {"hands": ["KS QD 9C 8H 7S", "AS 2D 3C 4H 6S"]},
            "expected": ["AS 2D 3C 4H 6S"],
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def lines(strings):
    return "".join(line + "\\n" for line in strings)


def gen_test_case(prop, description, inp, expected, f):
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{lines(inp["hands"])}" }}\n')
    f.write(f'-- output {{ "{lines(expected)}" }}\n\n')


def gen_main(f):
    f.write("def main (hands: []u8): []u8 =\n")
    f.write("  best_hands hands\n")
