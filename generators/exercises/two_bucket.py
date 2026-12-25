def gen_test_case(prop, description, inp, expected, f):
    bucket_one = inp["bucketOne"]
    bucket_two = inp["bucketTwo"]
    goal = inp["goal"]
    start_bucket = inp["startBucket"]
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
