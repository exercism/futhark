import "strain"

-- keep on empty list returns empty list
-- ==
-- entry: test_keep_all
-- input  { empty([0]i32) }
-- output { empty([0]i32) }

-- keeps everything
-- ==
-- entry: test_keep_all
-- input  { [1, 3, 5] }
-- output { [1, 3, 5] }

-- keeps nothing
-- ==
-- entry: test_keep_none
-- input  { [1, 3, 5] }
-- output { empty([0]i32) }

-- keeps first and last
-- ==
-- entry: test_keep_odd
-- input  { [1, 2, 3] }
-- output { [1, 3] }

-- keeps neither first nor last
-- ==
-- entry: test_keep_even
-- input  { [1, 2, 3] }
-- output { [2] }

-- keeps strings
-- ==
-- entry: test_keep_starts_with_z
-- input  { ["apple    ", "zebra    ", "banana   ", "zombies  ", "cherimoya", "zealot   "] }
-- output { ["zebra    ", "zombies  ", "zealot   "] }

-- keeps lists
-- ==
-- entry: test_keep_contains_5
-- input  { [[1, 2, 3], [5, 5, 5], [5, 1, 2], [2, 1, 2], [1, 5, 2], [2, 2, 1], [1, 2, 5]] }
-- output { [[5, 5, 5], [5, 1, 2], [1, 5, 2], [1, 2, 5]] }

-- discard on empty list returns empty list
-- ==
-- entry: test_discard_all
-- input  { empty([0]i32) }
-- output { empty([0]i32) }

-- discards everything
-- ==
-- entry: test_discard_all
-- input  { [1, 3, 5] }
-- output { empty([0]i32) }

-- discards nothing
-- ==
-- entry: test_discard_none
-- input  { [1, 3, 5] }
-- output { [1, 3, 5] }

-- discards first and last
-- ==
-- entry: test_discard_odd
-- input  { [1, 2, 3] }
-- output { [2] }

-- discards neither first nor last
-- ==
-- entry: test_discard_even
-- input  { [1, 2, 3] }
-- output { [1, 3] }

-- discards strings
-- ==
-- entry: test_discard_starts_with_z
-- input  { ["apple    ", "zebra    ", "banana   ", "zombies  ", "cherimoya", "zealot   "] }
-- output { ["apple    ", "banana   ", "cherimoya"] }

-- discards lists
-- ==
-- entry: test_discard_contains_5
-- input  { [[1, 2, 3], [5, 5, 5], [5, 1, 2], [2, 1, 2], [1, 5, 2], [2, 2, 1], [1, 2, 5]] }
-- output { [[1, 2, 3], [2, 1, 2], [2, 2, 1]] }

-- keeps duplicates in their original order
-- ==
-- entry: test_keep_odd
-- input  { [3, 1, 2, 3, 3, 4, 1] }
-- output { [3, 1, 3, 3, 1] }

-- discards without reordering what remains
-- ==
-- entry: test_discard_even
-- input  { [3, 1, 2, 3, 3, 4, 1] }
-- output { [3, 1, 3, 3, 1] }

-- keeps floating-point numbers
-- ==
-- entry: test_keep_negative
-- input  { [1.5, -2.5, 0.0, -0.5, 4.0] }
-- output { [-2.5, -0.5] }

-- discards floating-point numbers
-- ==
-- entry: test_discard_negative
-- input  { [1.5, -2.5, 0.0, -0.5, 4.0] }
-- output { [1.5, 0.0, 4.0] }

-- discards vowels from a string
-- ==
-- entry: test_discard_vowel
-- input  { "Futhark is fun" }
-- output { "Fthrk s fn" }

entry test_keep_all (list: []i32): []i32 =
  keep (\_ -> true) list

entry test_keep_none (list: []i32): []i32 =
  keep (\_ -> false) list

entry test_keep_odd (list: []i32): []i32 =
  keep (\x -> x % 2 == 1) list

entry test_keep_even (list: []i32): []i32 =
  keep (\x -> x % 2 == 0) list

entry test_keep_starts_with_z (list: [][]u8): [][]u8 =
  keep (\x -> x[0] == 'z') list

entry test_keep_contains_5 (list: [][]i32): [][]i32 =
  keep (any (== 5)) list

entry test_keep_negative (list: []f64): []f64 =
  keep (\x -> x < 0) list

entry test_keep_vowel (list: []u8): []u8 =
  keep (\x -> any (== x) "aeiouAEIOU") list

entry test_discard_all (list: []i32): []i32 =
  discard (\_ -> true) list

entry test_discard_none (list: []i32): []i32 =
  discard (\_ -> false) list

entry test_discard_odd (list: []i32): []i32 =
  discard (\x -> x % 2 == 1) list

entry test_discard_even (list: []i32): []i32 =
  discard (\x -> x % 2 == 0) list

entry test_discard_starts_with_z (list: [][]u8): [][]u8 =
  discard (\x -> x[0] == 'z') list

entry test_discard_contains_5 (list: [][]i32): [][]i32 =
  discard (any (== 5)) list

entry test_discard_negative (list: []f64): []f64 =
  discard (\x -> x < 0) list

entry test_discard_vowel (list: []u8): []u8 =
  discard (\x -> any (== x) "aeiouAEIOU") list
