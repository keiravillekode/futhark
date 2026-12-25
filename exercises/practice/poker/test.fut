import "poker"

-- single hand always wins
-- ==
-- input  { "4S 5S 7H 8D JC\n" }
-- output { "4S 5S 7H 8D JC\n" }

-- highest card out of all hands wins
-- ==
-- input  { "4D 5S 6S 8D 3C\n2S 4C 7S 9H 10H\n3S 4S 5D 6H JH\n" }
-- output { "3S 4S 5D 6H JH\n" }

-- a tie has multiple winners
-- ==
-- input  { "4D 5S 6S 8D 3C\n2S 4C 7S 9H 10H\n3S 4S 5D 6H JH\n3H 4H 5C 6C JD\n" }
-- output { "3S 4S 5D 6H JH\n3H 4H 5C 6C JD\n" }

-- multiple hands with the same high cards, tie compares next highest ranked, down to last card
-- ==
-- input  { "3S 5H 6S 8D 7H\n2S 5D 6D 8C 7S\n" }
-- output { "3S 5H 6S 8D 7H\n" }

-- winning high card hand also has the lowest card
-- ==
-- input  { "2S 5H 6S 8D 7H\n3S 4D 6D 8C 7S\n" }
-- output { "2S 5H 6S 8D 7H\n" }

-- one pair beats high card
-- ==
-- input  { "4S 5H 6C 8D KH\n2S 4H 6S 4D JH\n" }
-- output { "2S 4H 6S 4D JH\n" }

-- highest pair wins
-- ==
-- input  { "4S 2H 6S 2D JH\n2S 4H 6C 4D JD\n" }
-- output { "2S 4H 6C 4D JD\n" }

-- both hands have the same pair, high card wins
-- ==
-- input  { "4H 4S AH JC 3D\n4C 4D AS 5D 6C\n" }
-- output { "4H 4S AH JC 3D\n" }

-- two pairs beats one pair
-- ==
-- input  { "2S 8H 6S 8D JH\n4S 5H 4C 8C 5C\n" }
-- output { "4S 5H 4C 8C 5C\n" }

-- both hands have two pairs, highest ranked pair wins
-- ==
-- input  { "2S 8H 2D 8D 3H\n4S 5H 4C 8S 5D\n" }
-- output { "2S 8H 2D 8D 3H\n" }

-- both hands have two pairs, with the same highest ranked pair, tie goes to low pair
-- ==
-- input  { "2S QS 2C QD JH\nJD QH JS 8D QC\n" }
-- output { "JD QH JS 8D QC\n" }

-- both hands have two identically ranked pairs, tie goes to remaining card (kicker)
-- ==
-- input  { "JD QH JS 8D QC\nJS QS JC 2D QD\n" }
-- output { "JD QH JS 8D QC\n" }

-- both hands have two pairs that add to the same value, win goes to highest pair
-- ==
-- input  { "6S 6H 3S 3H AS\n7H 7S 2H 2S AC\n" }
-- output { "7H 7S 2H 2S AC\n" }

-- two pairs first ranked by largest pair
-- ==
-- input  { "5C 2S 5S 4H 4C\n6S 2S 6H 7C 2C\n" }
-- output { "6S 2S 6H 7C 2C\n" }

-- three of a kind beats two pair
-- ==
-- input  { "2S 8H 2H 8D JH\n4S 5H 4C 8S 4H\n" }
-- output { "4S 5H 4C 8S 4H\n" }

-- both hands have three of a kind, tie goes to highest ranked triplet
-- ==
-- input  { "2S 2H 2C 8D JH\n4S AH AS 8C AD\n" }
-- output { "4S AH AS 8C AD\n" }

-- with multiple decks, two players can have same three of a kind, ties go to highest remaining cards
-- ==
-- input  { "5S AH AS 7C AD\n4S AH AS 8C AD\n" }
-- output { "4S AH AS 8C AD\n" }

-- a straight beats three of a kind
-- ==
-- input  { "4S 5H 4C 8D 4H\n3S 4D 2S 6D 5C\n" }
-- output { "3S 4D 2S 6D 5C\n" }

-- aces can end a straight (10 J Q K A)
-- ==
-- input  { "4S 5H 4C 8D 4H\n10D JH QS KD AC\n" }
-- output { "10D JH QS KD AC\n" }

-- aces can start a straight (A 2 3 4 5)
-- ==
-- input  { "4S 5H 4C 8D 4H\n4D AH 3S 2D 5C\n" }
-- output { "4D AH 3S 2D 5C\n" }

-- aces cannot be in the middle of a straight (Q K A 2 3)
-- ==
-- input  { "2C 3D 7H 5H 2S\nQS KH AC 2D 3S\n" }
-- output { "2C 3D 7H 5H 2S\n" }

-- both hands with a straight, tie goes to highest ranked card
-- ==
-- input  { "4S 6C 7S 8D 5H\n5S 7H 8S 9D 6H\n" }
-- output { "5S 7H 8S 9D 6H\n" }

-- even though an ace is usually high, a 5-high straight is the lowest-scoring straight
-- ==
-- input  { "2H 3C 4D 5D 6H\n4S AH 3S 2D 5H\n" }
-- output { "2H 3C 4D 5D 6H\n" }

-- flush beats a straight
-- ==
-- input  { "4C 6H 7D 8D 5H\n2S 4S 5S 6S 7S\n" }
-- output { "2S 4S 5S 6S 7S\n" }

-- both hands have a flush, tie goes to high card, down to the last one if necessary
-- ==
-- input  { "2H 7H 8H 9H 6H\n3S 5S 6S 7S 8S\n" }
-- output { "2H 7H 8H 9H 6H\n" }

-- full house beats a flush
-- ==
-- input  { "3H 6H 7H 8H 5H\n4S 5H 4C 5D 4H\n" }
-- output { "4S 5H 4C 5D 4H\n" }

-- both hands have a full house, tie goes to highest-ranked triplet
-- ==
-- input  { "4H 4S 4D 9S 9D\n5H 5S 5D 8S 8D\n" }
-- output { "5H 5S 5D 8S 8D\n" }

-- with multiple decks, both hands have a full house with the same triplet, tie goes to the pair
-- ==
-- input  { "5H 5S 5D 9S 9D\n5H 5S 5D 8S 8D\n" }
-- output { "5H 5S 5D 9S 9D\n" }

-- four of a kind beats a full house
-- ==
-- input  { "4S 5H 4D 5D 4H\n3S 3H 2S 3D 3C\n" }
-- output { "3S 3H 2S 3D 3C\n" }

-- both hands have four of a kind, tie goes to high quad
-- ==
-- input  { "2S 2H 2C 8D 2D\n4S 5H 5S 5D 5C\n" }
-- output { "4S 5H 5S 5D 5C\n" }

-- with multiple decks, both hands with identical four of a kind, tie determined by kicker
-- ==
-- input  { "3S 3H 2S 3D 3C\n3S 3H 4S 3D 3C\n" }
-- output { "3S 3H 4S 3D 3C\n" }

-- straight flush beats four of a kind
-- ==
-- input  { "4S 5H 5S 5D 5C\n7S 8S 9S 6S 10S\n" }
-- output { "7S 8S 9S 6S 10S\n" }

-- aces can end a straight flush (10 J Q K A)
-- ==
-- input  { "KC AH AS AD AC\n10C JC QC KC AC\n" }
-- output { "10C JC QC KC AC\n" }

-- aces can start a straight flush (A 2 3 4 5)
-- ==
-- input  { "KS AH AS AD AC\n4H AH 3H 2H 5H\n" }
-- output { "4H AH 3H 2H 5H\n" }

-- aces cannot be in the middle of a straight flush (Q K A 2 3)
-- ==
-- input  { "2C AC QC 10C KC\nQH KH AH 2H 3H\n" }
-- output { "2C AC QC 10C KC\n" }

-- both hands have a straight flush, tie goes to highest-ranked card
-- ==
-- input  { "4H 6H 7H 8H 5H\n5S 7S 8S 9S 6S\n" }
-- output { "5S 7S 8S 9S 6S\n" }

-- even though an ace is usually high, a 5-high straight flush is the lowest-scoring straight flush
-- ==
-- input  { "2H 3H 4H 5H 6H\n4D AD 3D 2D 5D\n" }
-- output { "2H 3H 4H 5H 6H\n" }

-- the canonical tie has its winners next to each other at the end; here a losing hand must be dropped from between them
-- tied winners keep their order around a losing hand
-- ==
-- input  { "3S 4S 5D 6H JH\n4D 5S 6S 8D 3C\n3H 4H 5C 6C JD\n" }
-- output { "3S 4S 5D 6H JH\n3H 4H 5C 6C JD\n" }

-- the pair is compared before the other cards, which fails if the highest card of the hand is compared first
-- higher pair beats lower pair with higher kicker
-- ==
-- input  { "3S 3H AD 7C 9S\n4S 4H KD 7D 9C\n" }
-- output { "4S 4H KD 7D 9C\n" }

-- the pairs are compared before the remaining card, which fails if the highest card of the hand is compared first
-- higher two pairs beat lower two pairs with higher kicker
-- ==
-- input  { "3S 3H 2D 2C AS\n4S 4H 2S 2H 5D\n" }
-- output { "4S 4H 2S 2H 5D\n" }

-- the triplet is compared before the other cards, which fails if the highest card of the hand is compared first
-- higher triplet beats lower triplet with higher kickers
-- ==
-- input  { "5S 5H 5D KC QS\n6S 6H 6D 2C 3S\n" }
-- output { "6S 6H 6D 2C 3S\n" }

-- the highest and lowest cards of the first hand are four apart, but a pair leaves a gap, which fails if that difference alone is taken to mean a straight
-- a pair between cards four apart is not a straight
-- ==
-- input  { "3S 4D 4H 6C 7S\n2S 2H 2D 9C KS\n" }
-- output { "2S 2H 2D 9C KS\n" }

-- an ace is only low in the straight A 2 3 4 5, which fails if an ace is low whenever the hand has low cards
-- an ace beside low cards is still high without a straight
-- ==
-- input  { "KS QD 9C 8H 7S\nAS 2D 3C 4H 6S\n" }
-- output { "AS 2D 3C 4H 6S\n" }

def main (hands: []u8): []u8 =
  best_hands hands
