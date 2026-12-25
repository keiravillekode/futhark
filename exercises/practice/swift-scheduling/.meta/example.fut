type description = #now | #asap | #eow | #month i64 | #quarter i64

def seconds_per_hour: i64 = 3600

def seconds_per_day: i64 = 24 * seconds_per_hour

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

-- Monday is 0 and Sunday is 6, as 0000-03-01 is a Wednesday.
def weekday (days: i64): i64 =
  (days + 2) % 7

-- The first day of the month, or the Monday after that.
def first_workday (year: i64) (month: i64): i64 =
  let days = days_from_date year month 1
  in if weekday days > 4 then days + 7 - weekday days else days

-- The day before the next quarter starts, or the Friday before that.
def last_workday (year: i64) (quarter: i64): i64 =
  let days = days_from_date (year + quarter / 4) (3 * quarter % 12 + 1) 1 - 1
  in days - i64.max 0 (weekday days - 4)

def parse (digits: []u8): i64 =
  foldl (\number digit -> 10 * number + i64.u8 (digit - '0')) 0 digits

def format (width: i64) (number: i64): [width]u8 =
  tabulate width (\i -> '0' + u8.i64 (number / 10 ** (width - 1 - i) % 10))

def parse_description [n] (text: [n]u8): description =
  if text[0] == 'N' then #now
  else if text[0] == 'A' then #asap
  else if text[0] == 'E' then #eow
  else if text[0] == 'Q' then #quarter (parse (drop 1 text))
  else #month (parse (take (n - 1) text))

-- The seconds are counted from the start of the day, and can be a day or more.
def format_moment (days: i64) (seconds: i64): []u8 =
  let (year, month, day) = date_from_days (days + seconds / seconds_per_day)
  let seconds = seconds % seconds_per_day
  in format 4 year ++ "-" ++ format 2 month ++ "-" ++ format 2 day
     ++ "T" ++ format 2 (seconds / 3600) ++ ":" ++ format 2 (seconds / 60 % 60)
     ++ ":" ++ format 2 (seconds % 60)

def delivery_date (meeting_start: []u8) (description: []u8): []u8 =
  let field (start: i64) (width: i64): i64 = parse meeting_start[start:start + width]
  let (year, month, day, hour) = (field 0 4, field 5 2, field 8 2, field 11 2)
  let today = days_from_date year month day
  let seconds = seconds_per_hour * hour + 60 * field 14 2 + field 17 2
  let at (days: i64) (hour: i64): []u8 = format_moment days (seconds_per_hour * hour)
  in match parse_description description
     case #now -> format_moment today (seconds + 2 * seconds_per_hour)
     case #asap -> if hour < 13 then at today 17 else at (today + 1) 13
     case #eow ->
       if weekday today < 3
       then at (today + 4 - weekday today) 17
       else at (today + 6 - weekday today) 20
     case #month n -> at (first_workday (if month < n then year else year + 1) n) 8
     case #quarter n -> at (last_workday (if month <= 3 * n then year else year + 1) n) 8
