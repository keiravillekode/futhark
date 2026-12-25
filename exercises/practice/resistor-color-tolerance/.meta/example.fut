type color = #black | #brown | #red | #orange | #yellow | #green | #blue | #violet | #grey | #white | #gold | #silver

def value (band: color): i64 =
  match band
  case #black -> 0
  case #brown -> 1
  case #red -> 2
  case #orange -> 3
  case #yellow -> 4
  case #green -> 5
  case #blue -> 6
  case #violet -> 7
  case #grey -> 8
  case #white -> 9
  case _ -> assert false 0

def tolerance (band: color): []u8 =
  match band
  case #grey -> "0.05"
  case #violet -> "0.1"
  case #blue -> "0.25"
  case #green -> "0.5"
  case #brown -> "1"
  case #red -> "2"
  case #gold -> "5"
  case #silver -> "10"
  case _ -> assert false ""

-- The last `width` digits of a number.
def digits (width: i64) (number: i64): [width]u8 =
  tabulate width (\i -> '0' + u8.i64 (number / 10 ** (width - 1 - i) % 10))

-- A number has at least one digit, even if it is zero.
def whole (number: i64): []u8 =
  let width = loop width = 1 while number >= 10 ** width do width + 1
  in digits width number

-- A number divided by 10 ** places, without trailing zeros after the point.
def decimal (number: i64) (places: i64): []u8 =
  let (number, places) =
    loop (number, places) while places > 0 && number % 10 == 0 do
      (number / 10, places - 1)
  let scale = 10 ** places
  in if places == 0
     then whole number
     else whole (number / scale) ++ "." ++ digits places (number % scale)

def label [n] (bands: [n]color): []u8 =
  if n == 1
  then "0 ohms"
  else let significant = foldl (\number band -> 10 * number + value band) 0 bands[:n - 2]
       let ohms = significant * 10 ** value bands[n - 2]
       let (places, unit): (i64, []u8) =
         if ohms < 1000 then (0, "ohms")
         else if ohms < 1000000 then (3, "kiloohms")
         else (6, "megaohms")
       in decimal ohms places ++ " " ++ unit ++ " ±" ++ tolerance bands[n - 1] ++ "%"
