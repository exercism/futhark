def calculate_frequencies [m] [n] (texts: [m][n]u8): [26]i32 =
  let (tally, _) = loop (tally, i) = (replicate 26 0i32, 0) while i < m do
    let (tally, _) = loop (tally, j) = (tally, 0) while j < n do
      let letter = i64.u8 ((texts[i][j] | 32) - 'a')
      in
        if letter < 26
        then (tally with [letter] = tally[letter] + 1, j + 1)
        else (tally, j + 1)
    in
      (tally, i + 1)
  in
    tally
