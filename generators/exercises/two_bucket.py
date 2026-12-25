# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "the goal is the size of both buckets, so a solution "
            "that first checks whether to fill the other bucket takes two moves",
            "description": "Measure one step using buckets of the same size",
            "property": "measure",
            "input": {"bucketOne": 4, "bucketTwo": 4, "goal": 4, "startBucket": "two"},
            "expected": {"moves": 1, "goalBucket": "two", "otherBucket": 0},
        },
        {
            "comment": "no canonical case starts with bucket two and ends "
            "with the goal in bucket one, so this checks that the buckets "
            "are handled symmetrically",
            "description": "Measure using bucket one of size 3 and bucket two of size 5 - start with bucket two and end with bucket one",
            "property": "measure",
            "input": {"bucketOne": 3, "bucketTwo": 5, "goal": 3, "startBucket": "two"},
            "expected": {"moves": 2, "goalBucket": "one", "otherBucket": 5},
        },
        {
            "comment": "there are ten thousand million combinations of "
            "levels, too many for a table of every state or a small limit "
            "on the number of moves",
            "description": "Measure using large buckets",
            "property": "measure",
            "input": {"bucketOne": 99991, "bucketTwo": 100003, "goal": 50000, "startBucket": "one"},
            "expected": {"moves": 249990, "goalBucket": "one", "otherBucket": 100003},
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    bucket_one = inp["bucketOne"]
    bucket_two = inp["bucketTwo"]
    goal = inp["goal"]
    start_bucket = inp["startBucket"]
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ {bucket_one} {bucket_two} {goal} "{start_bucket}" }}\n')
    if "error" in expected:
        f.write("-- error: Error*\n\n")
    else:
        moves = expected["moves"]
        goal_bucket = expected["goalBucket"]
        other_bucket = expected["otherBucket"]
        f.write(f'-- output {{ {moves} "{goal_bucket}" {other_bucket} }}\n\n')


MAIN = """\
local def decode (name: []u8): bucket =
  if name[0] == 'o' then #one else #two

local def encode (b: bucket): []u8 =
  match b
  case #one -> "one"
  case #two -> "two"

def main (bucket_one: i32) (bucket_two: i32) (goal: i32) (start_bucket: []u8): (i32, []u8, i32) =
  let result = measure bucket_one bucket_two goal (decode start_bucket)
  in (result.moves, encode result.goal_bucket, result.other_bucket)
"""


def gen_main(f):
    f.write(MAIN)
