import "palindrome_products"

-- find the smallest palindrome from single digit factors
-- ==
-- entry: test_smallest
-- input  { 1 9 }
-- output { 1 [[1, 1]] }

-- find the largest palindrome from single digit factors
-- ==
-- entry: test_largest
-- input  { 1 9 }
-- output { 9 [[1, 9], [3, 3]] }

-- find the smallest palindrome from double digit factors
-- ==
-- entry: test_smallest
-- input  { 10 99 }
-- output { 121 [[11, 11]] }

-- find the largest palindrome from double digit factors
-- ==
-- entry: test_largest
-- input  { 10 99 }
-- output { 9009 [[91, 99]] }

-- find the smallest palindrome from triple digit factors
-- ==
-- entry: test_smallest
-- input  { 100 999 }
-- output { 10201 [[101, 101]] }

-- find the largest palindrome from triple digit factors
-- ==
-- entry: test_largest
-- input  { 100 999 }
-- output { 906609 [[913, 993]] }

-- find the smallest palindrome from four digit factors
-- ==
-- entry: test_smallest
-- input  { 1000 9999 }
-- output { 1002001 [[1001, 1001]] }

-- find the largest palindrome from four digit factors
-- ==
-- entry: test_largest
-- input  { 1000 9999 }
-- output { 99000099 [[9901, 9999]] }

-- empty result for smallest if no palindrome in the range
-- ==
-- entry: test_smallest
-- input  { 1002 1003 }
-- output { 0 empty([0][2]i32) }

-- empty result for largest if no palindrome in the range
-- ==
-- entry: test_largest
-- input  { 15 15 }
-- output { 0 empty([0][2]i32) }

-- error result for smallest if min is more than max
-- ==
-- entry: test_smallest
-- input  { 10000 1 }
-- error: Error*

-- error result for largest if min is more than max
-- ==
-- entry: test_largest
-- input  { 2 1 }
-- error: Error*

-- smallest product does not use the smallest factor
-- ==
-- entry: test_smallest
-- input  { 3215 4000 }
-- output { 10988901 [[3297, 3333]] }

entry test_smallest (min: i32) (max: i32): (i32, [][2]i32) =
  smallest min max

entry test_largest (min: i32) (max: i32): (i32, [][2]i32) =
  largest min max
