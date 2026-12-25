import "anagram"

-- no matches
-- ==
-- input  { "diaper" "hello\nworld\nzombies\npants\n" }
-- output { "" }

-- detects two anagrams
-- ==
-- input  { "solemn" "lemons\ncherry\nmelons\n" }
-- output { "lemons\nmelons\n" }

-- does not detect anagram subsets
-- ==
-- input  { "good" "dog\ngoody\n" }
-- output { "" }

-- detects anagram
-- ==
-- input  { "listen" "enlists\ngoogle\ninlets\nbanana\n" }
-- output { "inlets\n" }

-- detects three anagrams
-- ==
-- input  { "allergy" "gallery\nballerina\nregally\nclergy\nlargely\nleading\n" }
-- output { "gallery\nregally\nlargely\n" }

-- detects multiple anagrams with different case
-- ==
-- input  { "nose" "Eons\nONES\n" }
-- output { "Eons\nONES\n" }

-- does not detect non-anagrams with identical checksum
-- ==
-- input  { "mass" "last\n" }
-- output { "" }

-- detects anagrams case-insensitively
-- ==
-- input  { "Orchestra" "cashregister\nCarthorse\nradishes\n" }
-- output { "Carthorse\n" }

-- detects anagrams using case-insensitive subject
-- ==
-- input  { "Orchestra" "cashregister\ncarthorse\nradishes\n" }
-- output { "carthorse\n" }

-- detects anagrams using case-insensitive possible matches
-- ==
-- input  { "orchestra" "cashregister\nCarthorse\nradishes\n" }
-- output { "Carthorse\n" }

-- does not detect an anagram if the original word is repeated
-- ==
-- input  { "go" "goGoGO\n" }
-- output { "" }

-- anagrams must use all letters exactly once
-- ==
-- input  { "tapper" "patter\n" }
-- output { "" }

-- words are not anagrams of themselves even if letter case is completely different
-- ==
-- input  { "BANANA" "banana\n" }
-- output { "" }

-- words other than themselves can be anagrams
-- ==
-- input  { "LISTEN" "LISTEN\nSilent\n" }
-- output { "Silent\n" }

-- the letters of each candidate must be counted separately
-- does not combine letters of adjacent candidates
-- ==
-- input  { "listen" "lis\nten\nsilent\n" }
-- output { "silent\n" }

-- a candidate can match the subject up to the end of the subject
-- does not confuse a longer candidate with the subject
-- ==
-- input  { "stop" "stops\nsto\npots\n" }
-- output { "pots\n" }

-- no candidates
-- ==
-- input  { "stop" "" }
-- output { "" }

def main (subject: []u8) (candidates: []u8): []u8 =
  find_anagrams subject candidates
