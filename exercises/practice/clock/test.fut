import "clock"

-- on the hour
-- ==
-- entry: test_create
-- input  { 8 0 }
-- output { "08:00" }

-- past the hour
-- ==
-- entry: test_create
-- input  { 11 9 }
-- output { "11:09" }

-- midnight is zero hours
-- ==
-- entry: test_create
-- input  { 24 0 }
-- output { "00:00" }

-- hour rolls over
-- ==
-- entry: test_create
-- input  { 25 0 }
-- output { "01:00" }

-- hour rolls over continuously
-- ==
-- entry: test_create
-- input  { 100 0 }
-- output { "04:00" }

-- sixty minutes is next hour
-- ==
-- entry: test_create
-- input  { 1 60 }
-- output { "02:00" }

-- minutes roll over
-- ==
-- entry: test_create
-- input  { 0 160 }
-- output { "02:40" }

-- minutes roll over continuously
-- ==
-- entry: test_create
-- input  { 0 1723 }
-- output { "04:43" }

-- hour and minutes roll over
-- ==
-- entry: test_create
-- input  { 25 160 }
-- output { "03:40" }

-- hour and minutes roll over continuously
-- ==
-- entry: test_create
-- input  { 201 3001 }
-- output { "11:01" }

-- hour and minutes roll over to exactly midnight
-- ==
-- entry: test_create
-- input  { 72 8640 }
-- output { "00:00" }

-- negative hour
-- ==
-- entry: test_create
-- input  { -1 15 }
-- output { "23:15" }

-- negative hour rolls over
-- ==
-- entry: test_create
-- input  { -25 0 }
-- output { "23:00" }

-- negative hour rolls over continuously
-- ==
-- entry: test_create
-- input  { -91 0 }
-- output { "05:00" }

-- negative minutes
-- ==
-- entry: test_create
-- input  { 1 -40 }
-- output { "00:20" }

-- negative minutes roll over
-- ==
-- entry: test_create
-- input  { 1 -160 }
-- output { "22:20" }

-- negative minutes roll over continuously
-- ==
-- entry: test_create
-- input  { 1 -4820 }
-- output { "16:40" }

-- negative sixty minutes is previous hour
-- ==
-- entry: test_create
-- input  { 2 -60 }
-- output { "01:00" }

-- negative hour and minutes both roll over
-- ==
-- entry: test_create
-- input  { -25 -160 }
-- output { "20:20" }

-- negative hour and minutes both roll over continuously
-- ==
-- entry: test_create
-- input  { -121 -5810 }
-- output { "22:10" }

-- add minutes
-- ==
-- entry: test_add
-- input  { 10 0 3 }
-- output { "10:03" }

-- add no minutes
-- ==
-- entry: test_add
-- input  { 6 41 0 }
-- output { "06:41" }

-- add to next hour
-- ==
-- entry: test_add
-- input  { 0 45 40 }
-- output { "01:25" }

-- add more than one hour
-- ==
-- entry: test_add
-- input  { 10 0 61 }
-- output { "11:01" }

-- add more than two hours with carry
-- ==
-- entry: test_add
-- input  { 0 45 160 }
-- output { "03:25" }

-- add across midnight
-- ==
-- entry: test_add
-- input  { 23 59 2 }
-- output { "00:01" }

-- add more than one day (1500 min = 25 hrs)
-- ==
-- entry: test_add
-- input  { 5 32 1500 }
-- output { "06:32" }

-- add more than two days
-- ==
-- entry: test_add
-- input  { 1 1 3500 }
-- output { "11:21" }

-- subtract minutes
-- ==
-- entry: test_subtract
-- input  { 10 3 3 }
-- output { "10:00" }

-- subtract to previous hour
-- ==
-- entry: test_subtract
-- input  { 10 3 30 }
-- output { "09:33" }

-- subtract more than an hour
-- ==
-- entry: test_subtract
-- input  { 10 3 70 }
-- output { "08:53" }

-- subtract across midnight
-- ==
-- entry: test_subtract
-- input  { 0 3 4 }
-- output { "23:59" }

-- subtract more than two hours
-- ==
-- entry: test_subtract
-- input  { 0 0 160 }
-- output { "21:20" }

-- subtract more than two hours with borrow
-- ==
-- entry: test_subtract
-- input  { 6 15 160 }
-- output { "03:35" }

-- subtract more than one day (1500 min = 25 hrs)
-- ==
-- entry: test_subtract
-- input  { 5 32 1500 }
-- output { "04:32" }

-- subtract more than two days
-- ==
-- entry: test_subtract
-- input  { 2 20 3000 }
-- output { "00:20" }

-- clocks with same time
-- ==
-- entry: test_equal
-- input  { 15 37 15 37 }
-- output { true }

-- clocks a minute apart
-- ==
-- entry: test_equal
-- input  { 15 36 15 37 }
-- output { false }

-- clocks an hour apart
-- ==
-- entry: test_equal
-- input  { 14 37 15 37 }
-- output { false }

-- clocks with hour overflow
-- ==
-- entry: test_equal
-- input  { 10 37 34 37 }
-- output { true }

-- clocks with hour overflow by several days
-- ==
-- entry: test_equal
-- input  { 3 11 99 11 }
-- output { true }

-- clocks with negative hour
-- ==
-- entry: test_equal
-- input  { 22 40 -2 40 }
-- output { true }

-- clocks with negative hour that wraps
-- ==
-- entry: test_equal
-- input  { 17 3 -31 3 }
-- output { true }

-- clocks with negative hour that wraps multiple times
-- ==
-- entry: test_equal
-- input  { 13 49 -83 49 }
-- output { true }

-- clocks with minute overflow
-- ==
-- entry: test_equal
-- input  { 0 1 0 1441 }
-- output { true }

-- clocks with minute overflow by several days
-- ==
-- entry: test_equal
-- input  { 2 2 2 4322 }
-- output { true }

-- clocks with negative minute
-- ==
-- entry: test_equal
-- input  { 2 40 3 -20 }
-- output { true }

-- clocks with negative minute that wraps
-- ==
-- entry: test_equal
-- input  { 4 10 5 -1490 }
-- output { true }

-- clocks with negative minute that wraps multiple times
-- ==
-- entry: test_equal
-- input  { 6 15 6 -4305 }
-- output { true }

-- clocks with negative hours and minutes
-- ==
-- entry: test_equal
-- input  { 7 32 -12 -268 }
-- output { true }

-- clocks with negative hours and minutes that wrap
-- ==
-- entry: test_equal
-- input  { 18 7 -54 -11513 }
-- output { true }

-- full clock and zeroed clock
-- ==
-- entry: test_equal
-- input  { 24 0 0 0 }
-- output { true }

-- converting the hours to minutes before reducing them overflows a 32-bit integer
-- hours too large to convert to minutes
-- ==
-- entry: test_create
-- input  { 100000000 0 }
-- output { "16:00" }

-- adding the hours to the minutes before reducing them overflows a 32-bit integer
-- largest possible minutes
-- ==
-- entry: test_create
-- input  { 23 2147483647 }
-- output { "01:07" }

-- adding before reducing the minutes overflows a 32-bit integer
-- add the largest possible minutes
-- ==
-- entry: test_add
-- input  { 23 59 2147483647 }
-- output { "02:06" }

-- the smallest 32-bit integer cannot be negated, so subtracting is not always adding the negation
-- subtract the smallest possible minutes
-- ==
-- entry: test_subtract
-- input  { 0 0 -2147483648 }
-- output { "02:08" }

entry test_create (hour: i32) (minute: i32): []u8 =
  to_string (create hour minute)

entry test_add (hour: i32) (minute: i32) (minutes: i32): []u8 =
  to_string (add (create hour minute) minutes)

entry test_subtract (hour: i32) (minute: i32) (minutes: i32): []u8 =
  to_string (subtract (create hour minute) minutes)

entry test_equal (hour1: i32) (minute1: i32) (hour2: i32) (minute2: i32): bool =
  equal (create hour1 minute1) (create hour2 minute2)
