-- Shift each letter of the text by the matching letter of the key,
-- cycling through the key, with `combine` giving the direction.
def shift [k] [n] (combine: u8 -> u8 -> u8) (key: [k]u8) (text: [n]u8): [n]u8 =
  let rotate (i: i64) (letter: u8): u8 =
    'a' + combine (letter - 'a') (key[i % k] - 'a') % 26
  in map2 rotate (indices text) text

def encode [k] [n] (key: [k]u8) (plaintext: [n]u8): [n]u8 =
  shift (+) key plaintext

-- Adding 26 keeps the unsigned difference from wrapping below zero.
def decode [k] [n] (key: [k]u8) (ciphertext: [n]u8): [n]u8 =
  shift (\letter distance -> letter + 26 - distance) key ciphertext
