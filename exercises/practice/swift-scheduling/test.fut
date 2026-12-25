import "swift_scheduling"

-- NOW translates to two hours later
-- ==
-- input  { "2012-02-13T09:00:00" "NOW" }
-- output { "2012-02-13T11:00:00" }

-- ASAP before one in the afternoon translates to today at five in the afternoon
-- ==
-- input  { "1999-06-03T09:45:00" "ASAP" }
-- output { "1999-06-03T17:00:00" }

-- ASAP at one in the afternoon translates to tomorrow at one in the afternoon
-- ==
-- input  { "2008-12-21T13:00:00" "ASAP" }
-- output { "2008-12-22T13:00:00" }

-- ASAP after one in the afternoon translates to tomorrow at one in the afternoon
-- ==
-- input  { "2008-12-21T14:50:00" "ASAP" }
-- output { "2008-12-22T13:00:00" }

-- EOW on Monday translates to Friday at five in the afternoon
-- ==
-- input  { "2025-02-03T16:00:00" "EOW" }
-- output { "2025-02-07T17:00:00" }

-- EOW on Tuesday translates to Friday at five in the afternoon
-- ==
-- input  { "1997-04-29T10:50:00" "EOW" }
-- output { "1997-05-02T17:00:00" }

-- EOW on Wednesday translates to Friday at five in the afternoon
-- ==
-- input  { "2005-09-14T11:00:00" "EOW" }
-- output { "2005-09-16T17:00:00" }

-- EOW on Thursday translates to Sunday at eight in the evening
-- ==
-- input  { "2011-05-19T08:30:00" "EOW" }
-- output { "2011-05-22T20:00:00" }

-- EOW on Friday translates to Sunday at eight in the evening
-- ==
-- input  { "2022-08-05T14:00:00" "EOW" }
-- output { "2022-08-07T20:00:00" }

-- EOW translates to leap day
-- ==
-- input  { "2008-02-25T10:30:00" "EOW" }
-- output { "2008-02-29T17:00:00" }

-- 2M before the second month of this year translates to the first workday of the second month of this year
-- ==
-- input  { "2007-01-02T14:15:00" "2M" }
-- output { "2007-02-01T08:00:00" }

-- 11M in the eleventh month translates to the first workday of the eleventh month of next year
-- ==
-- input  { "2013-11-21T15:30:00" "11M" }
-- output { "2014-11-03T08:00:00" }

-- 4M in the eleventh month translates to the first workday of the fourth month of next year
-- ==
-- input  { "2019-11-18T15:15:00" "4M" }
-- output { "2020-04-01T08:00:00" }

-- Q1 in the first quarter translates to the last workday of the first quarter of this year
-- ==
-- input  { "2003-01-01T10:45:00" "Q1" }
-- output { "2003-03-31T08:00:00" }

-- Q4 in the second quarter translates to the last workday of the fourth quarter of this year
-- ==
-- input  { "2001-04-09T09:00:00" "Q4" }
-- output { "2001-12-31T08:00:00" }

-- Q3 in the fourth quarter translates to the last workday of the third quarter of next year
-- ==
-- input  { "2022-10-06T11:00:00" "Q3" }
-- output { "2023-09-29T08:00:00" }

-- Q2 starting in the last month of the second quarter translates to the last workday of the second quarter of this year
-- ==
-- input  { "2019-06-15T09:50:00" "Q2" }
-- output { "2019-06-28T08:00:00" }

-- two hours later can be in the next day, month and year, and keeps the minutes and seconds
-- NOW late on the last day of the year translates to next year
-- ==
-- input  { "2012-12-31T23:15:30" "NOW" }
-- output { "2013-01-01T01:15:30" }

-- 2100 is not a leap year, so there is no 29 February
-- NOW late on 28 February in a century that is not a leap year
-- ==
-- input  { "2100-02-28T22:45:00" "NOW" }
-- output { "2100-03-01T00:45:00" }

-- 2000 is a leap year, unlike most century years
-- ASAP on 28 February in a century that is a leap year
-- ==
-- input  { "2000-02-28T13:00:00" "ASAP" }
-- output { "2000-02-29T13:00:00" }

-- Sunday can be in the next year
-- EOW on Thursday the last day of the year translates to next year
-- ==
-- input  { "2020-12-31T12:00:00" "EOW" }
-- output { "2021-01-03T20:00:00" }

-- days before 1970 have a negative Unix time, where a remainder that rounds towards zero gives the wrong weekday
-- EOW on a Wednesday before 1970
-- ==
-- input  { "1969-07-16T09:32:00" "EOW" }
-- output { "1969-07-18T17:00:00" }

-- the month starts on a Sunday, where the canonical tests only skip a Saturday and a Sunday together
-- 12M in the eleventh month translates to the first workday of the twelfth month of this year
-- ==
-- input  { "2024-11-30T10:00:00" "12M" }
-- output { "2024-12-02T08:00:00" }

-- the delivery is in January, which algorithms that count years from March treat as part of the previous year
-- 1M in the twelfth month translates to the first workday of the first month of next year
-- ==
-- input  { "2021-12-31T16:00:00" "1M" }
-- output { "2022-01-03T08:00:00" }

-- the first quarter is a day longer in a leap year
-- Q1 on a leap day translates to the last workday of the first quarter of this year
-- ==
-- input  { "2024-02-29T10:00:00" "Q1" }
-- output { "2024-03-29T08:00:00" }

def main (meeting_start: []u8) (description: []u8): []u8 =
  delivery_date meeting_start description
