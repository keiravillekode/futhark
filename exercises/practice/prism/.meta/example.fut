type beam = {x: f64, y: f64, angle: f64}

type prism 'id = {id: id, x: f64, y: f64, angle: f64}

-- How close the beam must pass to a prism's position to hit it.
def tolerance: f64 = 0.01

-- How far the beam travels to reach the prism,
-- or infinity if the beam misses it.
def distance 'id (b: beam) (p: prism id): f64 =
  let radians = b.angle * f64.pi / 180
  let (dx, dy) = (p.x - b.x, p.y - b.y)
  let along = dx * f64.cos radians + dy * f64.sin radians
  let across = dy * f64.cos radians - dx * f64.sin radians
  in if along > tolerance && f64.abs across < tolerance then along else f64.inf

-- The index of the first prism the beam hits, or -1 if it hits none.
def next [n] 'id (b: beam) (prisms: [n]prism id): i64 =
  let candidate p i =
    let d = distance b p
    in if d < f64.inf then (d, i) else (f64.inf, -1)
  let nearer (d1, i1) (d2, i2) =
    if d2 < d1 then (d2, i2) else (d1, i1)
  let (_, i) = reduce nearer (f64.inf, -1) (map2 candidate prisms (iota n))
  in i

def find_sequence [n] 'id (start: beam) (prisms: [n]prism id): []id =
  let (_, _, hits) =
    loop (b, i, hits: []id) = (start, next start prisms, [])
    while i >= 0 do
      let p = prisms[i]
      let b = {x = p.x, y = p.y, angle = b.angle + p.angle}
      in (b, next b prisms, hits ++ [p.id])
  in hits
