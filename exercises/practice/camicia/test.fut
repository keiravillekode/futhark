import "camicia"

-- two cards, one trick
-- ==
-- input  { "2" "3" }
-- output { "finished" 2i64 1i64 }

-- three cards, one trick
-- ==
-- input  { "24" "3" }
-- output { "finished" 3i64 1i64 }

-- four cards, one trick
-- ==
-- input  { "24" "356" }
-- output { "finished" 4i64 1i64 }

-- the ace reigns supreme
-- ==
-- input  { "2A" "34567" }
-- output { "finished" 7i64 1i64 }

-- the king beats ace
-- ==
-- input  { "2A" "3456K" }
-- output { "finished" 7i64 1i64 }

-- the queen seduces the king
-- ==
-- input  { "2A78Q" "3456K" }
-- output { "finished" 10i64 1i64 }

-- the jack betrays the queen
-- ==
-- input  { "2A78Q" "3456K9J" }
-- output { "finished" 12i64 1i64 }

-- the 10 just wants to put on a show
-- ==
-- input  { "2A78QT" "3456K9J" }
-- output { "finished" 13i64 1i64 }

-- simple loop with decks of 3 cards
-- ==
-- input  { "J23" "4J5" }
-- output { "loop" 8i64 3i64 }

-- the story is starting to get a bit complicated
-- ==
-- input  { "266J4KQTKJQ23K56QQAA69KA8K2A9AQ4KKK35K8Q3Q7JKJ9J33KKQAK7TAQ7TJ45J9TQJJK6TJ6QJ5JQQ838A269K7JKK8KQ6TJTJQJT38KA69K2AATJ6A4JAJJ62J3K259J96KA5QJ2QKA3KJK256QJQQJ2J9Q77AQ7QJKJA778QTJTJJ92A2" "72TK82J9A56JQ6K65A4Q7J7T2Q822KJA55A4Q6QKT8Q2TJAQ8QQJJAA9TJK4QTTJKT2J7AKKJAJT8KA7QQJ3Q4A3AQQQ54KJTAQJ6JATA583K59Q877J7QQQA789AQAK8AAJ848KJATQ8J86TQJJAAJ5Q6JKQ8K4QQ6JK47JJ99AQQKA65K" }
-- output { "finished" 361i64 1i64 }

-- two tricks
-- ==
-- input  { "J" "3J" }
-- output { "finished" 5i64 2i64 }

-- more tricks
-- ==
-- input  { "J24" "3JA" }
-- output { "finished" 12i64 4i64 }

-- simple loop with decks of 4 cards
-- ==
-- input  { "23J6" "K5J7" }
-- output { "loop" 16i64 4i64 }

-- easy card combination
-- ==
-- input  { "48754T3973TT682854596528T9" "6947223673AAAAKKKKQQQQJJJJ" }
-- output { "finished" 40i64 4i64 }

-- easy card combination, inverted decks
-- ==
-- input  { "335732T767AAAAKKKKQQQQJJJJ" "5T826724926TT5484869859349" }
-- output { "finished" 40i64 4i64 }

-- mirrored decks
-- ==
-- input  { "2A3A3K4K2Q2QTJ5J6T29T73969" "6A4A7K4K7Q7Q5J8J4589T68385" }
-- output { "finished" 59i64 4i64 }

-- opposite decks
-- ==
-- input  { "4A9A4K9K6Q8Q8JTJ9846365243" "T732927875J7JTQTQ3K5K6A2A5" }
-- output { "finished" 151i64 21i64 }

-- random decks #1
-- ==
-- input  { "KT98J8697AK544J5J435867749" "63KAQTA2Q82TT2Q3K97A3Q5J26" }
-- output { "finished" 542i64 76i64 }

-- random decks #2
-- ==
-- input  { "8A485QJ26297KA8TK8T9K673K9" "T526QJA955373JA2Q3JQ4T4746" }
-- output { "finished" 327i64 42i64 }

-- Kleber 1999
-- ==
-- input  { "489JQ855K2A985TA4J3K692QK7" "TJ324T4753667AJQA72T3K968Q" }
-- output { "finished" 5790i64 805i64 }

-- Collins 2006
-- ==
-- input  { "A8QK9T3742Q32T9KA87745J92T" "4JAK8566A65Q46T8J257QJ33K9" }
-- output { "finished" 6913i64 960i64 }

-- Mann and Wu 2007
-- ==
-- input  { "K2KK336TK6A25579JAA34Q48J6" "452Q799Q7J98T3TJ4T8687AQ52" }
-- output { "finished" 7157i64 1007i64 }

-- Nessler 2012
-- ==
-- input  { "T367Q298284AT6K2TA5A24QJK4" "TQ46J93J933QK595K6578JA787" }
-- output { "finished" 7207i64 1015i64 }

-- Anderson 2013
-- ==
-- input  { "67A3Q35J32J745QT5AJ2K899K3" "4J6985T79Q27T84TA64A68QKK2" }
-- output { "finished" 7225i64 1016i64 }

-- Rucklidge 2014
-- ==
-- input  { "8J294458Q393628AAA94725QQ3" "K7T63JA76558T9T427KQTK6JJK" }
-- output { "finished" 7959i64 1122i64 }

-- Nessler 2021
-- ==
-- input  { "7234K96TA89Q7A48JJA432566J" "3T898KK255764357A9JK2QTQTQ" }
-- output { "finished" 7972i64 1106i64 }

-- Nessler 2022
-- ==
-- input  { "2TTAJ38Q25559243TQAKQJJ9QK" "T7636A8943KJ6K49785782A746" }
-- output { "finished" 8344i64 1164i64 }

-- Casella 2024, first infinite game found
-- ==
-- input  { "284K523Q6KQAJ35983AAJ44J75" "7786TT6T72Q6324KQTJ59899KA" }
-- output { "loop" 474i64 66i64 }

-- after three tricks the decks are what they were after the first trick, but the other player leads, so the game goes on; a solution that only compares the decks reports a loop
-- same decks with the other player to lead is not a loop
-- ==
-- input  { "2222J2" "J" }
-- output { "finished" 16i64 4i64 }

local def name (s: status): []u8 =
  match s
  case #finished -> "finished"
  case #loop -> "loop"

def main (player_a: []u8) (player_b: []u8): ([]u8, i64, i64) =
  let result = simulate_game player_a player_b
  in (name result.status, result.cards, result.tricks)
