import "simple_cipher"

-- Can encode
-- ==
-- entry: test_encode
-- input  { "abcdefghij" "aaaaaaaaaa" }
-- output { "abcdefghij" }

-- Can decode
-- ==
-- entry: test_decode
-- input  { "abcdefghij" "abcdefghij" }
-- output { "aaaaaaaaaa" }

-- Is reversible. I.e., if you apply decode to an encoded result, you must see the same plaintext encode parameter as a result of the decode method
-- ==
-- entry: test_roundtrip
-- input  { "abcdefghij" "abcdefghij" }
-- output { "abcdefghij" }

-- Can double shift encode
-- ==
-- entry: test_encode
-- input  { "iamapandabear" "iamapandabear" }
-- output { "qayaeaagaciai" }

-- Can wrap on encode
-- ==
-- entry: test_encode
-- input  { "abcdefghij" "zzzzzzzzzz" }
-- output { "zabcdefghi" }

-- Can wrap on decode
-- ==
-- entry: test_decode
-- input  { "abcdefghij" "zabcdefghi" }
-- output { "zzzzzzzzzz" }

-- Can encode messages longer than the key
-- ==
-- entry: test_encode
-- input  { "abc" "iamapandabear" }
-- output { "iboaqcnecbfcr" }

-- Can decode messages longer than the key
-- ==
-- entry: test_decode
-- input  { "abc" "iboaqcnecbfcr" }
-- output { "iamapandabear" }

-- only the start of the key is used, which fails if the key is extended by length-of-text - length-of-key letters
-- Can encode with a key longer than the message
-- ==
-- entry: test_encode
-- input  { "thequickbrownfox" "lazydog" }
-- output { "ehdoxwi" }

-- only the start of the key is used, which fails if the key is extended by length-of-text - length-of-key letters
-- Can decode with a key longer than the message
-- ==
-- entry: test_decode
-- input  { "thequickbrownfox" "ehdoxwi" }
-- output { "lazydog" }

-- the other cases shift by at most 17; these are the largest shifts, at both ends of the alphabet
-- Can encode with the largest shifts
-- ==
-- entry: test_encode
-- input  { "zy" "abyz" }
-- output { "zzxx" }

-- the other cases shift by at most 17; these are the largest shifts, at both ends of the alphabet
-- Can decode with the largest shifts
-- ==
-- entry: test_decode
-- input  { "zy" "zzxx" }
-- output { "abyz" }

-- the key is reused many times, with shifts that wrap some letters and not others, on a text that does not end where the key ends
-- Can encode with a key reused many times
-- ==
-- entry: test_encode
-- input  { "zmb" "thequickbrownfoxjumpsoverthelazydog" }
-- output { "stfpgjbwcqaxmrpwvvlbtnhfqfidxbykens" }

-- the key is reused many times, with shifts that wrap some letters and not others, on a text that does not end where the key ends
-- Can decode with a key reused many times
-- ==
-- entry: test_decode
-- input  { "zmb" "stfpgjbwcqaxmrpwvvlbtnhfqfidxbykens" }
-- output { "thequickbrownfoxjumpsoverthelazydog" }

entry test_encode (key: []u8) (plaintext: []u8): []u8 =
  encode key plaintext

entry test_decode (key: []u8) (ciphertext: []u8): []u8 =
  decode key ciphertext

entry test_roundtrip (key: []u8) (plaintext: []u8): []u8 =
  decode key (encode key plaintext)
