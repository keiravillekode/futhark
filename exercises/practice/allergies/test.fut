import "allergies"

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "eggs" 0i64 }
-- output { false }

-- allergic only to eggs
-- ==
-- entry: test_allergic_to
-- input  { "eggs" 1i64 }
-- output { true }

-- allergic to eggs and something else
-- ==
-- entry: test_allergic_to
-- input  { "eggs" 3i64 }
-- output { true }

-- allergic to something, but not eggs
-- ==
-- entry: test_allergic_to
-- input  { "eggs" 2i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "eggs" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "peanuts" 0i64 }
-- output { false }

-- allergic only to peanuts
-- ==
-- entry: test_allergic_to
-- input  { "peanuts" 2i64 }
-- output { true }

-- allergic to peanuts and something else
-- ==
-- entry: test_allergic_to
-- input  { "peanuts" 7i64 }
-- output { true }

-- allergic to something, but not peanuts
-- ==
-- entry: test_allergic_to
-- input  { "peanuts" 5i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "peanuts" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "shellfish" 0i64 }
-- output { false }

-- allergic only to shellfish
-- ==
-- entry: test_allergic_to
-- input  { "shellfish" 4i64 }
-- output { true }

-- allergic to shellfish and something else
-- ==
-- entry: test_allergic_to
-- input  { "shellfish" 14i64 }
-- output { true }

-- allergic to something, but not shellfish
-- ==
-- entry: test_allergic_to
-- input  { "shellfish" 10i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "shellfish" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "strawberries" 0i64 }
-- output { false }

-- allergic only to strawberries
-- ==
-- entry: test_allergic_to
-- input  { "strawberries" 8i64 }
-- output { true }

-- allergic to strawberries and something else
-- ==
-- entry: test_allergic_to
-- input  { "strawberries" 28i64 }
-- output { true }

-- allergic to something, but not strawberries
-- ==
-- entry: test_allergic_to
-- input  { "strawberries" 20i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "strawberries" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "tomatoes" 0i64 }
-- output { false }

-- allergic only to tomatoes
-- ==
-- entry: test_allergic_to
-- input  { "tomatoes" 16i64 }
-- output { true }

-- allergic to tomatoes and something else
-- ==
-- entry: test_allergic_to
-- input  { "tomatoes" 56i64 }
-- output { true }

-- allergic to something, but not tomatoes
-- ==
-- entry: test_allergic_to
-- input  { "tomatoes" 40i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "tomatoes" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "chocolate" 0i64 }
-- output { false }

-- allergic only to chocolate
-- ==
-- entry: test_allergic_to
-- input  { "chocolate" 32i64 }
-- output { true }

-- allergic to chocolate and something else
-- ==
-- entry: test_allergic_to
-- input  { "chocolate" 112i64 }
-- output { true }

-- allergic to something, but not chocolate
-- ==
-- entry: test_allergic_to
-- input  { "chocolate" 80i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "chocolate" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "pollen" 0i64 }
-- output { false }

-- allergic only to pollen
-- ==
-- entry: test_allergic_to
-- input  { "pollen" 64i64 }
-- output { true }

-- allergic to pollen and something else
-- ==
-- entry: test_allergic_to
-- input  { "pollen" 224i64 }
-- output { true }

-- allergic to something, but not pollen
-- ==
-- entry: test_allergic_to
-- input  { "pollen" 160i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "pollen" 255i64 }
-- output { true }

-- not allergic to anything
-- ==
-- entry: test_allergic_to
-- input  { "cats" 0i64 }
-- output { false }

-- allergic only to cats
-- ==
-- entry: test_allergic_to
-- input  { "cats" 128i64 }
-- output { true }

-- allergic to cats and something else
-- ==
-- entry: test_allergic_to
-- input  { "cats" 192i64 }
-- output { true }

-- allergic to something, but not cats
-- ==
-- entry: test_allergic_to
-- input  { "cats" 64i64 }
-- output { false }

-- allergic to everything
-- ==
-- entry: test_allergic_to
-- input  { "cats" 255i64 }
-- output { true }

-- no allergies
-- ==
-- entry: test_list
-- input  { 0i64 }
-- output { empty([0]u8) }

-- just eggs
-- ==
-- entry: test_list
-- input  { 1i64 }
-- output { "eggs\n" }

-- just peanuts
-- ==
-- entry: test_list
-- input  { 2i64 }
-- output { "peanuts\n" }

-- just strawberries
-- ==
-- entry: test_list
-- input  { 8i64 }
-- output { "strawberries\n" }

-- eggs and peanuts
-- ==
-- entry: test_list
-- input  { 3i64 }
-- output { "eggs\npeanuts\n" }

-- more than eggs but not peanuts
-- ==
-- entry: test_list
-- input  { 5i64 }
-- output { "eggs\nshellfish\n" }

-- lots of stuff
-- ==
-- entry: test_list
-- input  { 248i64 }
-- output { "strawberries\ntomatoes\nchocolate\npollen\ncats\n" }

-- everything
-- ==
-- entry: test_list
-- input  { 255i64 }
-- output { "eggs\npeanuts\nshellfish\nstrawberries\ntomatoes\nchocolate\npollen\ncats\n" }

-- no allergen score parts
-- ==
-- entry: test_list
-- input  { 509i64 }
-- output { "eggs\nshellfish\nstrawberries\ntomatoes\nchocolate\npollen\ncats\n" }

-- no allergen score parts without highest valid score
-- ==
-- entry: test_list
-- input  { 257i64 }
-- output { "eggs\n" }

-- 256 is an unlisted allergen: catches testing for the highest listed allergen with score >= 128
-- testing for cats allergy -> allergic only to an unlisted allergen
-- ==
-- entry: test_allergic_to
-- input  { "cats" 256i64 }
-- output { false }

-- the largest i64: catches solutions that overflow while doubling a power of two until it exceeds the score
-- list when: -> largest possible score
-- ==
-- entry: test_list
-- input  { 9223372036854775807i64 }
-- output { "eggs\npeanuts\nshellfish\nstrawberries\ntomatoes\nchocolate\npollen\ncats\n" }

local def name (item: allergen): []u8 =
  match item
    case #eggs -> "eggs"
    case #peanuts -> "peanuts"
    case #shellfish -> "shellfish"
    case #strawberries -> "strawberries"
    case #tomatoes -> "tomatoes"
    case #chocolate -> "chocolate"
    case #pollen -> "pollen"
    case #cats -> "cats"

local def same [m] [n] (first: [m]u8) (second: [n]u8): bool =
  m == n && and (map2 (==) first (second :> [m]u8))

local def allergen_named (text: []u8): allergen =
  if same text "eggs" then #eggs else
  if same text "peanuts" then #peanuts else
  if same text "shellfish" then #shellfish else
  if same text "strawberries" then #strawberries else
  if same text "tomatoes" then #tomatoes else
  if same text "chocolate" then #chocolate else
  if same text "pollen" then #pollen else
  assert (same text "cats") #cats

entry test_allergic_to (item: []u8) (score: i64): bool =
  allergic_to (allergen_named item) score

entry test_list (score: i64): []u8 =
  loop names = [] for item in list score do
    names ++ name item ++ "\n"
