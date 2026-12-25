def gigasecond: i64 = 1000000000

def seconds_per_day: i64 = 86400

-- Days from 0000-03-01 to the given date.
-- Counting years from March puts the leap day at the end of the year.
def days_from_date (year: i64) (month: i64) (day: i64): i64 =
  let year = if month < 3 then year - 1 else year
  let month = (month + 9) % 12
  in 365 * year + year / 4 - year / 100 + year / 400 + (153 * month + 2) / 5 + day - 1

def date_from_days (days: i64): (i64, i64, i64) =
  let cycle = days / 146097
  let day_of_cycle = days % 146097
  let year_of_cycle =
    (day_of_cycle - day_of_cycle / 1460 + day_of_cycle / 36524 - day_of_cycle / 146096) / 365
  let day_of_year =
    day_of_cycle - (365 * year_of_cycle + year_of_cycle / 4 - year_of_cycle / 100)
  let month = (5 * day_of_year + 2) / 153
  let day = day_of_year - (153 * month + 2) / 5 + 1
  let year = 400 * cycle + year_of_cycle
  in if month < 10 then (year, month + 3, day) else (year + 1, month - 9, day)

def parse (digits: []u8): i64 =
  foldl (\number digit -> 10 * number + i64.u8 (digit - '0')) 0 digits

def format (width: i64) (number: i64): [width]u8 =
  tabulate width (\i -> '0' + u8.i64 (number / 10 ** (width - 1 - i) % 10))

def add [n] (moment: [n]u8): []u8 =
  let field (start: i64) (width: i64): i64 =
    if start + width <= n then parse moment[start:start + width] else 0
  let days = days_from_date (field 0 4) (field 5 2) (field 8 2)
  let seconds = 3600 * field 11 2 + 60 * field 14 2 + field 17 2 + gigasecond
  let (year, month, day) = date_from_days (days + seconds / seconds_per_day)
  let seconds = seconds % seconds_per_day
  in format 4 year ++ "-" ++ format 2 month ++ "-" ++ format 2 day
     ++ "T" ++ format 2 (seconds / 3600) ++ ":" ++ format 2 (seconds / 60 % 60)
     ++ ":" ++ format 2 (seconds % 60)
