type position = {row: i64, column: i64}

type location = {start: position, end: position}

type search_result = #found location | #not_found

def is_found (result: search_result): bool =
  match result
    case #found _ ->
      true
    case #not_found ->
      false

def directions: [8][2]i64 = [
  [1, 0],
  [1, 1],
  [0, 1],
  [-1, 1],
  [-1, 0],
  [-1, -1],
  [0, -1],
  [1, -1]
]

def consider [m] [n] [k] (grid: [m][n]u8) (word: [k]u8) (sr: i64) (sc: i64) (dir: [2]i64): search_result =
  let result = #found {start = {row = sr + 1, column = sc + 1}, end = {row = sr + 1 + (k - 1) * dir[0], column = sc + 1 + (k - 1) * dir[1]}}
  in
    if dir[0] < 0 && sr - (k - 1) < 0 then #not_found else
    if dir[0] > 0 && sr + (k - 1) >= m then #not_found else
    if dir[1] < 0 && sc - (k - 1) < 0 then #not_found else
    if dir[1] > 0 && sc + (k - 1) >= n then #not_found else
    let (result, _) = loop (result, idx) = (result, 0) while idx < k do
      if grid[sr + idx * dir[0]][sc + idx * dir[1]] != word[idx]
      then (#not_found, k)
      else (result, idx + 1)
    in
      result

def search [m] [n] [k] (grid: [m][n]u8) (word: [k]u8): search_result =
  let (result, _) = loop (_, sr) = (#not_found, 0) while sr < m do
    let (result, _) = loop (_, sc) = (#not_found, 0) while sc < n do
      let (result, _) = loop (_, dir) = (#not_found, 0) while dir < length directions do
        let result = consider grid word sr sc directions[dir]
        in
          if is_found result
          then (result, length directions)
          else (result, dir + 1)
      in
        if is_found result
        then (result, n)
        else (result, sc + 1)
    in
      if is_found result
      then (result, m)
      else (result, sr + 1)
  in
    result
