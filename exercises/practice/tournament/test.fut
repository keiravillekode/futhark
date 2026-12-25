import "tournament"

-- just the header if no input
-- ==
-- input  { "" }
-- output { "Team                           | MP |  W |  D |  L |  P\n" }

-- a win is three points, a loss is zero points
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  1 |  1 |  0 |  0 |  3\nBlithering Badgers             |  1 |  0 |  0 |  1 |  0\n" }

-- a win can also be expressed as a loss
-- ==
-- input  { "Blithering Badgers;Allegoric Alaskans;loss\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  1 |  1 |  0 |  0 |  3\nBlithering Badgers             |  1 |  0 |  0 |  1 |  0\n" }

-- a different team can win
-- ==
-- input  { "Blithering Badgers;Allegoric Alaskans;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nBlithering Badgers             |  1 |  1 |  0 |  0 |  3\nAllegoric Alaskans             |  1 |  0 |  0 |  1 |  0\n" }

-- a draw is one point each
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;draw\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  1 |  0 |  1 |  0 |  1\nBlithering Badgers             |  1 |  0 |  1 |  0 |  1\n" }

-- There can be more than one match
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;win\nAllegoric Alaskans;Blithering Badgers;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  2 |  2 |  0 |  0 |  6\nBlithering Badgers             |  2 |  0 |  0 |  2 |  0\n" }

-- There can be more than one winner
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;loss\nAllegoric Alaskans;Blithering Badgers;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  2 |  1 |  0 |  1 |  3\nBlithering Badgers             |  2 |  1 |  0 |  1 |  3\n" }

-- There can be more than two teams
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;win\nBlithering Badgers;Courageous Californians;win\nCourageous Californians;Allegoric Alaskans;loss\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  2 |  2 |  0 |  0 |  6\nBlithering Badgers             |  2 |  1 |  0 |  1 |  3\nCourageous Californians        |  2 |  0 |  0 |  2 |  0\n" }

-- typical input
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;win\nDevastating Donkeys;Courageous Californians;draw\nDevastating Donkeys;Allegoric Alaskans;win\nCourageous Californians;Blithering Badgers;loss\nBlithering Badgers;Devastating Donkeys;loss\nAllegoric Alaskans;Courageous Californians;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nDevastating Donkeys            |  3 |  2 |  1 |  0 |  7\nAllegoric Alaskans             |  3 |  2 |  0 |  1 |  6\nBlithering Badgers             |  3 |  1 |  0 |  2 |  3\nCourageous Californians        |  3 |  0 |  1 |  2 |  1\n" }

-- incomplete competition (not all pairs have played)
-- ==
-- input  { "Allegoric Alaskans;Blithering Badgers;loss\nDevastating Donkeys;Allegoric Alaskans;loss\nCourageous Californians;Blithering Badgers;draw\nAllegoric Alaskans;Courageous Californians;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  3 |  2 |  0 |  1 |  6\nBlithering Badgers             |  2 |  1 |  1 |  0 |  4\nCourageous Californians        |  2 |  0 |  1 |  1 |  1\nDevastating Donkeys            |  1 |  0 |  0 |  1 |  0\n" }

-- ties broken alphabetically
-- ==
-- input  { "Courageous Californians;Devastating Donkeys;win\nAllegoric Alaskans;Blithering Badgers;win\nDevastating Donkeys;Allegoric Alaskans;loss\nCourageous Californians;Blithering Badgers;win\nBlithering Badgers;Devastating Donkeys;draw\nAllegoric Alaskans;Courageous Californians;draw\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  3 |  2 |  1 |  0 |  7\nCourageous Californians        |  3 |  2 |  1 |  0 |  7\nBlithering Badgers             |  3 |  0 |  1 |  2 |  1\nDevastating Donkeys            |  3 |  0 |  1 |  2 |  1\n" }

-- ensure points sorted numerically
-- ==
-- input  { "Devastating Donkeys;Blithering Badgers;win\nDevastating Donkeys;Blithering Badgers;win\nDevastating Donkeys;Blithering Badgers;win\nDevastating Donkeys;Blithering Badgers;win\nBlithering Badgers;Devastating Donkeys;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nDevastating Donkeys            |  5 |  4 |  0 |  1 | 12\nBlithering Badgers             |  5 |  1 |  0 |  4 |  3\n" }

-- the canonical team names all start with different letters; here whole names must be compared, both to tell teams apart and to order them, and one name is the start of another
-- team names that start alike are different teams
-- ==
-- input  { "Devastating Donkeys;Devastating Dingoes;draw\nDevastating Donkeys Reserves;Devastating Donkeys;draw\nDevastating Dingoes;Devastating Donkeys Reserves;draw\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nDevastating Dingoes            |  2 |  0 |  2 |  0 |  2\nDevastating Donkeys            |  2 |  0 |  2 |  0 |  2\nDevastating Donkeys Reserves   |  2 |  0 |  2 |  0 |  2\n" }

-- teams with equal points are ordered by name alone, which fails if the number of wins is used to break ties
-- ties are not broken by wins
-- ==
-- input  { "Courageous Californians;Devastating Donkeys;win\nAllegoric Alaskans;Blithering Badgers;draw\nCourageous Californians;Allegoric Alaskans;loss\nBlithering Badgers;Devastating Donkeys;draw\nDevastating Donkeys;Courageous Californians;win\nBlithering Badgers;Allegoric Alaskans;draw\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nAllegoric Alaskans             |  3 |  1 |  2 |  0 |  5\nDevastating Donkeys            |  3 |  1 |  1 |  1 |  4\nBlithering Badgers             |  3 |  0 |  3 |  0 |  3\nCourageous Californians        |  3 |  1 |  0 |  2 |  3\n" }

-- the canonical cases only have two digits in the points column; here matches played and matches drawn need two digits as well
-- every column can hold two digits
-- ==
-- input  { "Blithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;draw\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;loss\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\nBlithering Badgers;Allegoric Alaskans;win\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nBlithering Badgers             | 33 | 12 | 11 | 10 | 47\nAllegoric Alaskans             | 33 | 10 | 11 | 12 | 41\n" }

-- a name of 30 characters fills the first column, which catches off-by-one errors when padding names
-- longest team name
-- ==
-- input  { "Extraordinarily Long Team Name;Blithering Badgers;loss\n" }
-- output { "Team                           | MP |  W |  D |  L |  P\nBlithering Badgers             |  1 |  1 |  0 |  0 |  3\nExtraordinarily Long Team Name |  1 |  0 |  0 |  1 |  0\n" }

def main (rows: []u8): []u8 =
  tally rows
