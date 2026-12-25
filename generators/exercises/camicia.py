# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "after three tricks the decks are what they were after "
            "the first trick, but the other player leads, so the game goes on; "
            "a solution that only compares the decks reports a loop",
            "description": "same decks with the other player to lead is not a loop",
            "property": "simulate_game",
            "input": {
                "playerA": ["2", "2", "2", "2", "J", "2"],
                "playerB": ["J"],
            },
            "expected": {"status": "finished", "cards": 16, "tricks": 4},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def deck(cards):
    return "".join("T" if card == "10" else card for card in cards)


def gen_test_case(prop, description, inp, expected, f):
    player_a = deck(inp["playerA"])
    player_b = deck(inp["playerB"])
    status = expected["status"]
    cards = expected["cards"]
    tricks = expected["tricks"]
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{player_a}" "{player_b}" }}\n')
    f.write(f'-- output {{ "{status}" {cards}i64 {tricks}i64 }}\n\n')


def gen_main(f):
    f.write("local def name (s: status): []u8 =\n")
    f.write("  match s\n")
    f.write('  case #finished -> "finished"\n')
    f.write('  case #loop -> "loop"\n\n')
    f.write("def main (player_a: []u8) (player_b: []u8): ([]u8, i64, i64) =\n")
    f.write("  let result = simulate_game player_a player_b\n")
    f.write("  in (name result.status, result.cards, result.tricks)\n")
