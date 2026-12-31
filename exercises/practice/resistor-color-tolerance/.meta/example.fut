def equal [m] [n] (first: [m]u8) (second: [n]u8): bool =
  if m != n then false else
  let same = loop same = true for i < n do
    same && (first[i] == second[i])
  in
    same

def colorCode (color: []u8): i32 =
  if equal color "black" then 0 else
  if equal color "brown" then 1 else
  if equal color "red" then 2 else
  if equal color "orange" then 3 else
  if equal color "yellow" then 4 else
  if equal color "green" then 5 else
  if equal color "blue" then 6 else
  if equal color "violet" then 7 else
  if equal color "grey" then 8 else
  if equal color "white" then 9 else
  if equal color "gold" then 10 else
  if equal color "silver" then 11 else
  assert false 0

def tolerance (code : i32): []u8 =
  if code == 8 then " ±0.05%" else
  if code == 7 then " ±0.1%" else
  if code == 6 then " ±0.25%" else
  if code == 5 then " ±0.5%" else
  if code == 1 then " ±1%" else
  if code == 2 then " ±2%" else
  if code == 10 then " ±5%" else
  if code == 11 then " ±10%" else
  assert false ""

def find_offsets [n] (colors: [n]u8): []i64 =
  if length colors == 0 then [] else
  let offsets = loop offsets = [0] for i < n do
    if colors[i] == ' '
    then offsets ++ [i + 1]
    else offsets
  in
    offsets

def color_codes (colors: []u8): []i32 =
  let offsets = find_offsets colors
  let count = length offsets
  let codes = loop codes = [] for i < count do
    let word =
      if i == count - 1
      then colors[offsets[i]:]
      else colors[offsets[i]:offsets[i + 1] - 1]
    in
      codes ++ [colorCode word]
  in
    codes

def label_value (first: u8) (second: u8) (third: u8) (remainder: i32): []u8 =
  if remainder == 0 then (
    if second == '0' && third == '0' then [ first ] else
    if third == '0' then [ first, '.', second ] else
    [ first, '.', second, third ]
  ) else if remainder == 1 then (
    if third == '0' then (
      if first == '0' then [ second ] else [ first, second ]
    ) else (
      if first == '0' then [ second, '.', third ] else [ first, second, '.', third ]
    )
  ) else if remainder == 2 then (
    [ first, second, third ]
  ) else assert false ""

def label_unit (quotient: i32): []u8 =
  if quotient == 0 then " ohms" else
  if quotient == 1 then " kiloohms" else
  if quotient == 2 then " megaohms" else
  if quotient == 3 then " gigaohms" else
  assert false ""

def label (first: i32) (second: i32) (third: i32) (fourth: i32): []u8 =
  let first_digit = u8.i32 (first + '0')
  let second_digit = u8.i32 (second + '0')
  let third_digit = u8.i32 (third + '0')
  in
    (label_value first_digit second_digit third_digit (fourth % 3)) ++ (label_unit (fourth / 3))

def label_decoder (colors: []u8): []u8 =
  let codes = color_codes colors
  in
    if length codes == 1 then assert (codes[0] == 0) ("0 ohms") else
    if length codes == 4 then (label codes[0] codes[1] 0 (codes[2] + 1)) ++ (tolerance codes[3]) else
    (label codes[0] codes[1] codes[2] (codes[3] + 2)) ++ (tolerance codes[4])
