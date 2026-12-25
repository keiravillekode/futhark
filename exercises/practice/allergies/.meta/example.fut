type allergen = #eggs | #peanuts | #shellfish | #strawberries | #tomatoes | #chocolate | #pollen | #cats

-- The allergens in order of increasing value.
def allergens: []allergen =
  [#eggs, #peanuts, #shellfish, #strawberries, #tomatoes, #chocolate, #pollen, #cats]

-- The position of the allergen's bit in a score.
def bit (item: allergen): i32 =
  match item
  case #eggs -> 0
  case #peanuts -> 1
  case #shellfish -> 2
  case #strawberries -> 3
  case #tomatoes -> 4
  case #chocolate -> 5
  case #pollen -> 6
  case #cats -> 7

def allergic_to (item: allergen) (score: i64): bool =
  i64.get_bit (bit item) score == 1

def list (score: i64): []allergen =
  filter (\item -> allergic_to item score) allergens
