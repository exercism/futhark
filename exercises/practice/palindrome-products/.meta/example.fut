def is_palindrome (n: i32): bool =
  if n % 10 == 0 then
    n == 0
  else
    let (n, acc) = loop (n, acc) = (n, 0) while n > acc do
      (n / 10, 10 * acc + n % 10)
    in
      n == acc || n == acc / 10

def smallest (min: i32) (max: i32): (i32, [][2]i32) =
  assert (min <= max) (
    let (product, factors, _) = loop (product, factors, i) = (i32.highest, [], min) while i <= max && i * i <= product do
      let (product, factors, _) = loop (product, factors, j) = (product, factors, i) while j <= max && i * j <= product do
        let candidate = i * j
        in
          if !(is_palindrome candidate) then (product, factors, j + 1)
          else if candidate < product then (candidate, [[i, j]], j + 1)
          else (candidate, factors ++ [[i, j]], j + 1)
      in
        (product, factors, i + 1)
    in
      if product == i32.highest then (0, [])
      else (product, factors))

def largest (min: i32) (max: i32): (i32, [][2]i32) =
  assert (min <= max) (
    let (product, factors, _) = loop (product, factors, j) = (i32.lowest, [], max) while j >= min && j * j >= product do
      let (product, factors, _) = loop (product, factors, i) = (product, factors, j) while i >= min && i * j >= product do
        let candidate = i * j
        in
          if !(is_palindrome candidate) then (product, factors, i - 1)
          else if candidate > product then (candidate, [[i, j]], i - 1)
          else (candidate, factors ++ [[i, j]], i - 1)
      in
        (product, factors, j - 1)
    in
      if product == i32.lowest then (0, [])
      else (product, factors))
