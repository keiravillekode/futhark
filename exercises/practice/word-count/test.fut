import "word_count"

-- count one word
-- ==
-- input  { "word" }
-- output { "word\n" [1i64] }

-- count one of each word
-- ==
-- input  { "one of each" }
-- output { "one\nof\neach\n" [1i64, 1i64, 1i64] }

-- multiple occurrences of a word
-- ==
-- input  { "one fish two fish red fish blue fish" }
-- output { "one\nfish\ntwo\nred\nblue\n" [1i64, 4i64, 1i64, 1i64, 1i64] }

-- handles cramped lists
-- ==
-- input  { "one,two,three" }
-- output { "one\ntwo\nthree\n" [1i64, 1i64, 1i64] }

-- handles expanded lists
-- ==
-- input  { "one,\ntwo,\nthree" }
-- output { "one\ntwo\nthree\n" [1i64, 1i64, 1i64] }

-- ignore punctuation
-- ==
-- input  { "car: carpet as java: javascript!!&@$%^&" }
-- output { "car\ncarpet\nas\njava\njavascript\n" [1i64, 1i64, 1i64, 1i64, 1i64] }

-- include numbers
-- ==
-- input  { "testing, 1, 2 testing" }
-- output { "testing\n1\n2\n" [2i64, 1i64, 1i64] }

-- normalize case
-- ==
-- input  { "go Go GO Stop stop" }
-- output { "go\nstop\n" [3i64, 2i64] }

-- with apostrophes
-- ==
-- input  { "'First: don't laugh. Then: don't cry. You're getting it.'" }
-- output { "first\ndon't\nlaugh\nthen\ncry\nyou're\ngetting\nit\n" [1i64, 2i64, 1i64, 1i64, 1i64, 1i64, 1i64, 1i64] }

-- with quotations
-- ==
-- input  { "Joe can't tell between 'large' and large." }
-- output { "joe\ncan't\ntell\nbetween\nlarge\nand\n" [1i64, 1i64, 1i64, 1i64, 2i64, 1i64] }

-- substrings from the beginning
-- ==
-- input  { "Joe can't tell between app, apple and a." }
-- output { "joe\ncan't\ntell\nbetween\napp\napple\nand\na\n" [1i64, 1i64, 1i64, 1i64, 1i64, 1i64, 1i64, 1i64] }

-- multiple spaces not detected as a word
-- ==
-- input  { " multiple   whitespaces" }
-- output { "multiple\nwhitespaces\n" [1i64, 1i64] }

-- alternating word separators not detected as a word
-- ==
-- input  { ",\n,one,\n ,two \n 'three'" }
-- output { "one\ntwo\nthree\n" [1i64, 1i64, 1i64] }

-- quotation for word with apostrophe
-- ==
-- input  { "can, can't, 'can't'" }
-- output { "can\ncan't\n" [1i64, 2i64] }

-- there are no words, so both results are empty
-- empty sentence
-- ==
-- input  { empty([0]u8) }
-- output { empty([0]u8) empty([0]i64) }

-- a sentence without words, which starts and ends with an apostrophe that has only one neighbour
-- only punctuation
-- ==
-- input  { "' ... '' ?! '" }
-- output { empty([0]u8) empty([0]i64) }

-- a word may have more than one apostrophe inside it, which catches matching a single optional apostrophe
-- several apostrophes in a word
-- ==
-- input  { "Rock'n'roll isn't rock 'n' roll" }
-- output { "rock'n'roll\nisn't\nrock\nn\nroll\n" [1i64, 1i64, 1i64, 1i64, 1i64] }

-- an apostrophe at only one end of a word is not part of the word, which catches removing quotes only in pairs
-- apostrophes at one end of a word
-- ==
-- input  { "'Tis the dogs' bowl, 'tis the dog's" }
-- output { "tis\nthe\ndogs\nbowl\ndog's\n" [2i64, 2i64, 1i64, 1i64, 1i64] }

-- words with the same letters in a different order differ, which catches comparing words by length and a sum or product
-- anagrams are different words
-- ==
-- input  { "listen silent LISTEN enlist silent listen" }
-- output { "listen\nsilent\nenlist\n" [3i64, 2i64, 1i64] }

-- @ [ ` { are next to the letters in ASCII, and / : are next to the digits, which catches an off-by-one error in a range check
-- punctuation next to letters and digits in ASCII
-- ==
-- input  { "A@Z[a`z{0/9:0" }
-- output { "a\nz\n0\n9\n" [2i64, 2i64, 2i64, 1i64] }

def main (sentence: []u8): ([]u8, []i64) =
  count_words sentence
