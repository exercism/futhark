type bucket = #one | #two

type result = {moves: i32, goal_bucket: bucket, other_bucket: i32}

def gcd (a: i32) (b: i32) : i32 =
  let (a, _) = loop (a, b) = (a, b) while b != 0 do
    (b, a % b)
  in
    a

def solve (capacity_source: i32) (capacity_sink: i32) (goal: i32): result =
  if goal == capacity_source then { moves = 1, goal_bucket = #one, other_bucket = 0 } else
  if goal == capacity_sink then { moves = 2, goal_bucket = #two, other_bucket = capacity_source } else
  let (contents_source, contents_sink, moves) = loop (contents_source, contents_sink, moves) = (0, 0, 0) while contents_source != goal && contents_sink != goal do
    if contents_source == 0 then (capacity_source, contents_sink, moves + 1) else
    if contents_sink == capacity_sink then (contents_source, 0, moves + 1) else
    if contents_source + contents_sink < capacity_sink then (0, contents_source + contents_sink, moves + 1) else
    (contents_source + contents_sink - capacity_sink, capacity_sink, moves + 1)
  in
    if contents_source == goal then { moves = moves, goal_bucket = #one, other_bucket = contents_sink } else
    { moves = moves, goal_bucket = #two, other_bucket = contents_source }

def measure (bucket_one: i32) (bucket_two: i32) (goal: i32) (start_bucket: bucket): result =
  assert (goal <= (i32.max bucket_one bucket_two) && goal % (gcd bucket_one bucket_two) == 0) (
    let answer = if start_bucket == #one then solve bucket_one bucket_two goal else solve bucket_two bucket_one goal
    in
      if answer.goal_bucket == start_bucket
      then { moves = answer.moves, goal_bucket = #one, other_bucket = answer.other_bucket }
      else { moves = answer.moves, goal_bucket = #two, other_bucket = answer.other_bucket }
  )
