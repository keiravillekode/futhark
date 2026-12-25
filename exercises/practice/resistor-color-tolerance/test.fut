import "resistor_color_tolerance"

-- Orange, orange, black and red
-- ==
-- input  { "orange\norange\nblack\nred\n" }
-- output { "33 ohms ±2%" }

-- Blue, grey, brown and violet
-- ==
-- input  { "blue\ngrey\nbrown\nviolet\n" }
-- output { "680 ohms ±0.1%" }

-- Red, black, red and green
-- ==
-- input  { "red\nblack\nred\ngreen\n" }
-- output { "2 kiloohms ±0.5%" }

-- Green, brown, orange and grey
-- ==
-- input  { "green\nbrown\norange\ngrey\n" }
-- output { "51 kiloohms ±0.05%" }

-- Only one band
-- ==
-- input  { "black\n" }
-- output { "0 ohms" }

-- Orange, orange, yellow, black and brown
-- ==
-- input  { "orange\norange\nyellow\nblack\nbrown\n" }
-- output { "334 ohms ±1%" }

-- Red, green, yellow, yellow and brown
-- ==
-- input  { "red\ngreen\nyellow\nyellow\nbrown\n" }
-- output { "2.54 megaohms ±1%" }

-- Blue, grey, white, brown and brown
-- ==
-- input  { "blue\ngrey\nwhite\nbrown\nbrown\n" }
-- output { "6.89 kiloohms ±1%" }

-- Violet, orange, red and grey
-- ==
-- input  { "violet\norange\nred\ngrey\n" }
-- output { "7.3 kiloohms ±0.05%" }

-- Brown, red, orange, green and blue
-- ==
-- input  { "brown\nred\norange\ngreen\nblue\n" }
-- output { "12.3 megaohms ±0.25%" }

-- Brown, black, brown, yellow and violet
-- ==
-- input  { "brown\nblack\nbrown\nyellow\nviolet\n" }
-- output { "1.01 megaohms ±0.1%" }

-- Brown, black, red and red
-- ==
-- input  { "brown\nblack\nred\nred\n" }
-- output { "1 kiloohms ±2%" }

-- gold is not a tolerance in any other test
-- Yellow, violet, red and gold
-- ==
-- input  { "yellow\nviolet\nred\ngold\n" }
-- output { "4.7 kiloohms ±5%" }

-- silver is not a tolerance in any other test
-- Red, red, black and silver
-- ==
-- input  { "red\nred\nblack\nsilver\n" }
-- output { "22 ohms ±10%" }

-- the zeros of a whole number stay: catches removing trailing zeros without checking they follow a decimal point
-- Brown, black, yellow and brown
-- ==
-- input  { "brown\nblack\nyellow\nbrown\n" }
-- output { "100 kiloohms ±1%" }

-- leading black bands: catches assembling the value from the digits of the bands as characters
-- Black, black, red, orange and green
-- ==
-- input  { "black\nblack\nred\norange\ngreen\n" }
-- output { "2 kiloohms ±0.5%" }

-- zero ohms from several bands: catches formatting zero as an empty string, and counting digits with a logarithm
-- Black, black, white and violet
-- ==
-- input  { "black\nblack\nwhite\nviolet\n" }
-- output { "0 ohms ±0.1%" }

-- the largest resistance does not fit in 32 bits, and megaohms is the largest unit
-- White, white, white, white and grey
-- ==
-- input  { "white\nwhite\nwhite\nwhite\ngrey\n" }
-- output { "999000 megaohms ±0.05%" }

local def same [m] [n] (first: [m]u8) (second: [n]u8): bool =
  m == n && and (map2 (==) first (second :> [m]u8))

local def color_named (text: []u8): color =
  if same text "black" then #black else
  if same text "brown" then #brown else
  if same text "red" then #red else
  if same text "orange" then #orange else
  if same text "yellow" then #yellow else
  if same text "green" then #green else
  if same text "blue" then #blue else
  if same text "violet" then #violet else
  if same text "grey" then #grey else
  if same text "white" then #white else
  if same text "gold" then #gold else
  assert (same text "silver") #silver

def main [n] (colors: [n]u8): []u8 =
  let ends = filter (\i -> colors[i] == '\n') (iota n)
  let starts = map (\end -> end + 1) (rotate (-1) ends) with [0] = 0
  in label (map2 (\start end -> color_named colors[start:end]) starts ends)
