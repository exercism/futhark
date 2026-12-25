def rows (count: i64): [count][count]i32 =
  let (grid, _) = loop (grid, i) = (replicate count (replicate count 0i32), 0) while i < count do
    let (row, _) = loop (row, j) = ((replicate count 0i32) with [0] = 1 with [i] = 1, 1) while j < i do
      (row with [j] = grid[i - 1][j - 1] + grid[i - 1][j], j + 1)
    in
       (grid with [i] = row, i + 1)
  in
    grid
