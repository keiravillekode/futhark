# The canonical cases that use a random key are excluded in tests.toml,
# as Futhark functions are pure and cannot generate a random key.
#
# The extra cases target corner cases of common solutions.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "only the start of the key is used, which fails if "
            "the key is extended by length-of-text - length-of-key letters",
            "description": "Can encode with a key longer than the message",
            "property": "encode",
            "input": {"key": "thequickbrownfox", "plaintext": "lazydog"},
            "expected": "ehdoxwi",
        },
        {
            "comment": "only the start of the key is used, which fails if "
            "the key is extended by length-of-text - length-of-key letters",
            "description": "Can decode with a key longer than the message",
            "property": "decode",
            "input": {"key": "thequickbrownfox", "ciphertext": "ehdoxwi"},
            "expected": "lazydog",
        },
        {
            "comment": "the other cases shift by at most 17; "
            "these are the largest shifts, at both ends of the alphabet",
            "description": "Can encode with the largest shifts",
            "property": "encode",
            "input": {"key": "zy", "plaintext": "abyz"},
            "expected": "zzxx",
        },
        {
            "comment": "the other cases shift by at most 17; "
            "these are the largest shifts, at both ends of the alphabet",
            "description": "Can decode with the largest shifts",
            "property": "decode",
            "input": {"key": "zy", "ciphertext": "zzxx"},
            "expected": "abyz",
        },
        {
            "comment": "the key is reused many times, with shifts that wrap "
            "some letters and not others, on a text that does not end "
            "where the key ends",
            "description": "Can encode with a key reused many times",
            "property": "encode",
            "input": {
                "key": "zmb",
                "plaintext": "thequickbrownfoxjumpsoverthelazydog",
            },
            "expected": "stfpgjbwcqaxmrpwvvlbtnhfqfidxbykens",
        },
        {
            "comment": "the key is reused many times, with shifts that wrap "
            "some letters and not others, on a text that does not end "
            "where the key ends",
            "description": "Can decode with a key reused many times",
            "property": "decode",
            "input": {
                "key": "zmb",
                "ciphertext": "stfpgjbwcqaxmrpwvvlbtnhfqfidxbykens",
            },
            "expected": "thequickbrownfoxjumpsoverthelazydog",
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    key = inp["key"]
    if "plaintext" in inp and "ciphertext" in inp:
        prop = "roundtrip"
        text = inp["plaintext"]
    elif prop == "encode":
        text = inp["plaintext"]
    else:
        text = inp["ciphertext"]
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f'-- input  {{ "{key}" "{text}" }}\n')
    f.write(f'-- output {{ "{expected}" }}\n\n')


def gen_main(f):
    f.write("entry test_encode (key: []u8) (plaintext: []u8): []u8 =\n")
    f.write("  encode key plaintext\n\n")

    f.write("entry test_decode (key: []u8) (ciphertext: []u8): []u8 =\n")
    f.write("  decode key ciphertext\n\n")

    f.write("entry test_roundtrip (key: []u8) (plaintext: []u8): []u8 =\n")
    f.write("  decode key (encode key plaintext)\n")
