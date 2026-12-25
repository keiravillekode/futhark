import "alphametics"

-- puzzle with three letters
-- ==
-- input  { "I + BB == ILL" }
-- output { "BIL" [9, 1, 0] }

-- solution must have unique value for each letter
-- ==
-- input  { "A == B" }
-- output { empty([0]u8) empty([0]i32) }

-- leading zero solution is invalid
-- ==
-- input  { "ACA + DD == BD" }
-- output { empty([0]u8) empty([0]i32) }

-- puzzle with two digits final carry
-- ==
-- input  { "A + A + A + A + A + A + A + A + A + A + A + B == BCC" }
-- output { "ABC" [9, 1, 0] }

-- puzzle with four letters
-- ==
-- input  { "AS + A == MOM" }
-- output { "AMOS" [9, 1, 0, 2] }

-- puzzle with six letters
-- ==
-- input  { "NO + NO + TOO == LATE" }
-- output { "AELNOT" [0, 2, 1, 7, 4, 9] }

-- puzzle with seven letters
-- ==
-- input  { "HE + SEES + THE == LIGHT" }
-- output { "EGHILST" [4, 2, 5, 0, 1, 9, 7] }

-- puzzle with eight letters
-- ==
-- input  { "SEND + MORE == MONEY" }
-- output { "DEMNORSY" [7, 5, 1, 6, 0, 8, 9, 2] }

-- puzzle with ten letters
-- ==
-- input  { "AND + A + STRONG + OFFENSE + AS + A + GOOD == DEFENSE" }
-- output { "ADEFGNORST" [5, 3, 4, 7, 8, 0, 2, 1, 6, 9] }

-- puzzle with ten letters and 199 addends
-- ==
-- input  { "THIS + A + FIRE + THEREFORE + FOR + ALL + HISTORIES + I + TELL + A + TALE + THAT + FALSIFIES + ITS + TITLE + TIS + A + LIE + THE + TALE + OF + THE + LAST + FIRE + HORSES + LATE + AFTER + THE + FIRST + FATHERS + FORESEE + THE + HORRORS + THE + LAST + FREE + TROLL + TERRIFIES + THE + HORSES + OF + FIRE + THE + TROLL + RESTS + AT + THE + HOLE + OF + LOSSES + IT + IS + THERE + THAT + SHE + STORES + ROLES + OF + LEATHERS + AFTER + SHE + SATISFIES + HER + HATE + OFF + THOSE + FEARS + A + TASTE + RISES + AS + SHE + HEARS + THE + LEAST + FAR + HORSE + THOSE + FAST + HORSES + THAT + FIRST + HEAR + THE + TROLL + FLEE + OFF + TO + THE + FOREST + THE + HORSES + THAT + ALERTS + RAISE + THE + STARES + OF + THE + OTHERS + AS + THE + TROLL + ASSAILS + AT + THE + TOTAL + SHIFT + HER + TEETH + TEAR + HOOF + OFF + TORSO + AS + THE + LAST + HORSE + FORFEITS + ITS + LIFE + THE + FIRST + FATHERS + HEAR + OF + THE + HORRORS + THEIR + FEARS + THAT + THE + FIRES + FOR + THEIR + FEASTS + ARREST + AS + THE + FIRST + FATHERS + RESETTLE + THE + LAST + OF + THE + FIRE + HORSES + THE + LAST + TROLL + HARASSES + THE + FOREST + HEART + FREE + AT + LAST + OF + THE + LAST + TROLL + ALL + OFFER + THEIR + FIRE + HEAT + TO + THE + ASSISTERS + FAR + OFF + THE + TROLL + FASTS + ITS + LIFE + SHORTER + AS + STARS + RISE + THE + HORSES + REST + SAFE + AFTER + ALL + SHARE + HOT + FISH + AS + THEIR + AFFILIATES + TAILOR + A + ROOFS + FOR + THEIR + SAFE == FORTRESSES" }
-- output { "AEFHILORST" [1, 0, 5, 8, 7, 2, 6, 3, 4, 9] }

-- only a number with several digits is barred from starting with zero; here the one letter word C must be zero
-- one letter word can be zero
-- ==
-- input  { "AB + C + DD == ACC" }
-- output { "ABCD" [1, 2, 0, 8] }

-- the sum is too small to fill three digits, so every candidate has a leading zero in the result, whatever order the search tries them in
-- leading zero in the result is invalid
-- ==
-- input  { "A + B == CDE" }
-- output { empty([0]u8) empty([0]i32) }

def main (puzzle: []u8): ([]u8, []i32) =
  unzip (solve puzzle)
