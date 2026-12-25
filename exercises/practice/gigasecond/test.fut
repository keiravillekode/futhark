import "gigasecond"

-- date only specification of time
-- ==
-- input  { "2011-04-25" }
-- output { "2043-01-01T01:46:40" }

-- second test for date only specification of time
-- ==
-- input  { "1977-06-13" }
-- output { "2009-02-19T01:46:40" }

-- third test for date only specification of time
-- ==
-- input  { "1959-07-19" }
-- output { "1991-03-27T01:46:40" }

-- full time specified
-- ==
-- input  { "2015-01-24T22:00:00" }
-- output { "2046-10-02T23:46:40" }

-- full time with day roll-over
-- ==
-- input  { "2015-01-24T23:59:59" }
-- output { "2046-10-03T01:46:39" }

-- 2100 is not a leap year, unlike 2000
-- crosses a century that is not a leap year
-- ==
-- input  { "2070-01-01" }
-- output { "2101-09-10T01:46:40" }

-- the result is the extra day of a leap year
-- arrives on a leap day
-- ==
-- input  { "1992-06-22T10:13:20" }
-- output { "2024-02-29T12:00:00" }

-- moments before 1970 have a negative Unix time, where rounding towards zero gives the wrong day
-- starts and ends before 1970
-- ==
-- input  { "1930-03-01T00:00:01" }
-- output { "1961-11-07T01:46:41" }

def main (moment: []u8): []u8 =
  add moment
