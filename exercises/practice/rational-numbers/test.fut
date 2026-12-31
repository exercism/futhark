import "rational_numbers"

-- Add two positive rational numbers
-- ==
-- entry: test_add
-- input  { 1 2 2 3 }
-- output { 7 6 }

-- Add a positive rational number and a negative rational number
-- ==
-- entry: test_add
-- input  { 1 2 -2 3 }
-- output { -1 6 }

-- Add two negative rational numbers
-- ==
-- entry: test_add
-- input  { -1 2 -2 3 }
-- output { -7 6 }

-- Add a rational number to its additive inverse
-- ==
-- entry: test_add
-- input  { 1 2 -1 2 }
-- output { 0 1 }

-- Subtract two positive rational numbers
-- ==
-- entry: test_sub
-- input  { 1 2 2 3 }
-- output { -1 6 }

-- Subtract a positive rational number and a negative rational number
-- ==
-- entry: test_sub
-- input  { 1 2 -2 3 }
-- output { 7 6 }

-- Subtract two negative rational numbers
-- ==
-- entry: test_sub
-- input  { -1 2 -2 3 }
-- output { 1 6 }

-- Subtract a rational number from itself
-- ==
-- entry: test_sub
-- input  { 1 2 1 2 }
-- output { 0 1 }

-- Multiply two positive rational numbers
-- ==
-- entry: test_mul
-- input  { 1 2 2 3 }
-- output { 1 3 }

-- Multiply a negative rational number by a positive rational number
-- ==
-- entry: test_mul
-- input  { -1 2 2 3 }
-- output { -1 3 }

-- Multiply two negative rational numbers
-- ==
-- entry: test_mul
-- input  { -1 2 -2 3 }
-- output { 1 3 }

-- Multiply a rational number by its reciprocal
-- ==
-- entry: test_mul
-- input  { 1 2 2 1 }
-- output { 1 1 }

-- Multiply a rational number by 1
-- ==
-- entry: test_mul
-- input  { 1 2 1 1 }
-- output { 1 2 }

-- Multiply a rational number by 0
-- ==
-- entry: test_mul
-- input  { 1 2 0 1 }
-- output { 0 1 }

-- Divide two positive rational numbers
-- ==
-- entry: test_div
-- input  { 1 2 2 3 }
-- output { 3 4 }

-- Divide a positive rational number by a negative rational number
-- ==
-- entry: test_div
-- input  { 1 2 -2 3 }
-- output { -3 4 }

-- Divide two negative rational numbers
-- ==
-- entry: test_div
-- input  { -1 2 -2 3 }
-- output { 3 4 }

-- Divide a rational number by 1
-- ==
-- entry: test_div
-- input  { 1 2 1 1 }
-- output { 1 2 }

-- Absolute value of a positive rational number
-- ==
-- entry: test_abs
-- input  { 1 2 }
-- output { 1 2 }

-- Absolute value of a positive rational number with negative numerator and denominator
-- ==
-- entry: test_abs
-- input  { -1 -2 }
-- output { 1 2 }

-- Absolute value of a negative rational number
-- ==
-- entry: test_abs
-- input  { -1 2 }
-- output { 1 2 }

-- Absolute value of a negative rational number with negative denominator
-- ==
-- entry: test_abs
-- input  { 1 -2 }
-- output { 1 2 }

-- Absolute value of zero
-- ==
-- entry: test_abs
-- input  { 0 1 }
-- output { 0 1 }

-- Absolute value of a rational number is reduced to lowest terms
-- ==
-- entry: test_abs
-- input  { 2 4 }
-- output { 1 2 }

-- Raise a positive rational number to a positive integer power
-- ==
-- entry: test_exprational
-- input  { 1 2 3 }
-- output { 1 8 }

-- Raise a negative rational number to a positive integer power
-- ==
-- entry: test_exprational
-- input  { -1 2 3 }
-- output { -1 8 }

-- Raise a positive rational number to a negative integer power
-- ==
-- entry: test_exprational
-- input  { 3 5 -2 }
-- output { 25 9 }

-- Raise a negative rational number to an even negative integer power
-- ==
-- entry: test_exprational
-- input  { -3 5 -2 }
-- output { 25 9 }

-- Raise a negative rational number to an odd negative integer power
-- ==
-- entry: test_exprational
-- input  { -3 5 -3 }
-- output { -125 27 }

-- Raise zero to an integer power
-- ==
-- entry: test_exprational
-- input  { 0 1 5 }
-- output { 0 1 }

-- Raise one to an integer power
-- ==
-- entry: test_exprational
-- input  { 1 1 4 }
-- output { 1 1 }

-- Raise a positive rational number to the power of zero
-- ==
-- entry: test_exprational
-- input  { 1 2 0 }
-- output { 1 1 }

-- Raise a negative rational number to the power of zero
-- ==
-- entry: test_exprational
-- input  { -1 2 0 }
-- output { 1 1 }

-- Raise a real number to a positive rational number
-- ==
-- entry: test_expreal
-- input  { 8.0 4 3 }
-- output { 16.0 }

-- Raise a real number to a negative rational number
-- ==
-- entry: test_expreal
-- input  { 9.0 -1 2 }
-- output { 0.3333333333333333 }

-- Raise a real number to a zero rational number
-- ==
-- entry: test_expreal
-- input  { 2.0 0 1 }
-- output { 1.0 }

-- Reduce a positive rational number to lowest terms
-- ==
-- entry: test_reduce
-- input  { 2 4 }
-- output { 1 2 }

-- Reduce places the minus sign on the numerator
-- ==
-- entry: test_reduce
-- input  { 3 -4 }
-- output { -3 4 }

-- Reduce a negative rational number to lowest terms
-- ==
-- entry: test_reduce
-- input  { -4 6 }
-- output { -2 3 }

-- Reduce a rational number with a negative denominator to lowest terms
-- ==
-- entry: test_reduce
-- input  { 3 -9 }
-- output { -1 3 }

-- Reduce zero to lowest terms
-- ==
-- entry: test_reduce
-- input  { 0 6 }
-- output { 0 1 }

-- Reduce an integer to lowest terms
-- ==
-- entry: test_reduce
-- input  { -14 7 }
-- output { -2 1 }

-- Reduce one to lowest terms
-- ==
-- entry: test_reduce
-- input  { 13 13 }
-- output { 1 1 }

-- Reduce zero with a negative denominator
-- ==
-- entry: test_reduce
-- input  { 0 -6 }
-- output { 0 1 }

-- Reduce a rational number with a negative numerator and denominator to lowest terms
-- ==
-- entry: test_reduce
-- input  { -4 -6 }
-- output { 2 3 }

-- Add two rational numbers with a large common denominator
-- ==
-- entry: test_add
-- input  { 1 100000 1 100000 }
-- output { 1 50000 }

-- Subtract two rational numbers with large denominators that share a factor
-- ==
-- entry: test_sub
-- input  { 1 60000 1 90000 }
-- output { 1 180000 }

-- Multiply two rational numbers with large factors that cancel
-- ==
-- entry: test_mul
-- input  { 1000000000 3 9 1000000000 }
-- output { 3 1 }

-- Divide two rational numbers with large factors that cancel
-- ==
-- entry: test_div
-- input  { 1000000000 3 -1000000000 7 }
-- output { -7 3 }

entry test_add (a1: i32) (b1: i32) (a2: i32) (b2: i32): (i32, i32) =
  let r = add {num = a1, den = b1} {num = a2, den = b2}
  in (r.num, r.den)

entry test_sub (a1: i32) (b1: i32) (a2: i32) (b2: i32): (i32, i32) =
  let r = sub {num = a1, den = b1} {num = a2, den = b2}
  in (r.num, r.den)

entry test_mul (a1: i32) (b1: i32) (a2: i32) (b2: i32): (i32, i32) =
  let r = mul {num = a1, den = b1} {num = a2, den = b2}
  in (r.num, r.den)

entry test_div (a1: i32) (b1: i32) (a2: i32) (b2: i32): (i32, i32) =
  let r = div {num = a1, den = b1} {num = a2, den = b2}
  in (r.num, r.den)

entry test_abs (a: i32) (b: i32): (i32, i32) =
  let r = abs {num = a, den = b}
  in (r.num, r.den)

entry test_reduce (a: i32) (b: i32): (i32, i32) =
  let r = reduce {num = a, den = b}
  in (r.num, r.den)

entry test_exprational (a: i32) (b: i32) (n: i32): (i32, i32) =
  let r = exprational {num = a, den = b} n
  in (r.num, r.den)

entry test_expreal (x: f64) (a: i32) (b: i32): f64 =
  expreal x {num = a, den = b}
