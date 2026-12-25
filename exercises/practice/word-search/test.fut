import "word_search"

-- Should accept an initial game grid and a target search word
-- ==
-- input  { ["jefblpepre"] "clojure" }
-- output { [0, 0, 0, 0] }

-- Should locate one word written left to right
-- ==
-- input  { ["clojurermt"] "clojure" }
-- output { [1, 1, 1, 7] }

-- Should locate the same word written left to right in a different position
-- ==
-- input  { ["mtclojurer"] "clojure" }
-- output { [1, 3, 1, 9] }

-- Should locate a different left to right word
-- ==
-- input  { ["coffeelplx"] "coffee" }
-- output { [1, 1, 1, 6] }

-- Should locate that different left to right word in a different position
-- ==
-- input  { ["xcoffeezlp"] "coffee" }
-- output { [1, 2, 1, 7] }

-- Should locate a left to right word in two line grid
-- ==
-- input  { ["jefblpepre", "tclojurerm"] "clojure" }
-- output { [2, 2, 2, 8] }

-- Should locate a left to right word in three line grid
-- ==
-- input  { ["camdcimgtc", "jefblpepre", "clojurermt"] "clojure" }
-- output { [3, 1, 3, 7] }

-- Should locate a left to right word in ten line grid
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "clojure" }
-- output { [10, 1, 10, 7] }

-- Should locate that left to right word in a different position in a ten line grid
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "clojurermt", "jalaycalmp"] "clojure" }
-- output { [9, 1, 9, 7] }

-- Should locate a different left to right word in a ten line grid
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "fortranftw", "alxhpburyi", "clojurermt", "jalaycalmp"] "fortran" }
-- output { [7, 1, 7, 7] }

-- Should locate a single word written right to left
-- ==
-- input  { ["rixilelhrs"] "elixir" }
-- output { [1, 6, 1, 1] }

-- Should locate multiple words written in different horizontal directions
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "elixir" }
-- output { [5, 6, 5, 1] }

-- Should locate words written top to bottom
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "ecmascript" }
-- output { [1, 10, 10, 10] }

-- Should locate words written bottom to top
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "rust" }
-- output { [5, 9, 2, 9] }

-- Should locate words written top left to bottom right
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "java" }
-- output { [1, 1, 4, 4] }

-- Should locate words written bottom right to top left
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "lua" }
-- output { [9, 8, 7, 6] }

-- Should locate words written bottom left to top right
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "lisp" }
-- output { [6, 3, 3, 6] }

-- Should locate words written top right to bottom left
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "ruby" }
-- output { [6, 8, 9, 5] }

-- Should fail to locate a word that is not in the puzzle
-- ==
-- input  { ["jefblpepre", "camdcimgtc", "oivokprjsm", "pbwasqroua", "rixilelhrs", "wolcqlirpc", "screeaumgr", "alxhpburyi", "jalaycalmp", "clojurermt"] "haskell" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: aef
-- ==
-- input  { ["abc", "def"] "aef" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: ced
-- ==
-- input  { ["abc", "def"] "ced" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: abf
-- ==
-- input  { ["abc", "def"] "abf" }
-- output { [0, 0, 0, 0] }

-- Should fail to locate words that are not on horizontal, vertical, or diagonal lines: cbd
-- ==
-- input  { ["abc", "def"] "cbd" }
-- output { [0, 0, 0, 0] }

-- Should not concatenate different lines to find a horizontal word
-- ==
-- input  { ["abceli", "xirdfg"] "elixir" }
-- output { [0, 0, 0, 0] }

-- Should not wrap around horizontally to find a word
-- ==
-- input  { ["silabcdefp"] "lisp" }
-- output { [0, 0, 0, 0] }

-- Should not wrap around vertically to find a word
-- ==
-- input  { ["s", "u", "r", "a", "b", "c", "t"] "rust" }
-- output { [0, 0, 0, 0] }

-- Should locate a left to right word that fills the last row
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "stuvwx" }
-- output { [4, 1, 4, 6] }

-- Should locate a right to left word that fills the first row
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "fedcba" }
-- output { [1, 6, 1, 1] }

-- Should locate a top to bottom word that fills the first column
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "agms" }
-- output { [1, 1, 4, 1] }

-- Should locate a bottom to top word that fills the last column
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "xrlf" }
-- output { [4, 6, 1, 6] }

-- Should locate a top left to bottom right word from corner to border
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "ahov" }
-- output { [1, 1, 4, 4] }

-- Should locate a bottom right to top left word from corner to border
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "xqjc" }
-- output { [4, 6, 1, 3] }

-- Should locate a bottom left to top right word from corner to border
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "snid" }
-- output { [4, 1, 1, 4] }

-- Should locate a top right to bottom left word from corner to border
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "fkpu" }
-- output { [1, 6, 4, 3] }

-- Should not wrap around diagonally to find a word
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "els" }
-- output { [0, 0, 0, 0] }

-- Should not locate a word that continues beyond the grid
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "stuvwxy" }
-- output { [0, 0, 0, 0] }

-- Should locate a word of a single letter
-- ==
-- input  { ["abcdef", "ghijkl", "mnopqr", "stuvwx"] "p" }
-- output { [3, 4, 3, 4] }

local def encode (result: search_result): [4]i32 =
  match result
    case #found {start, end} ->
      map i32.i64 [start.row, start.column, end.row, end.column]
    case #not_found -> [0, 0, 0, 0]

def main (grid: [][]u8) (word: []u8): [4]i32 =
  encode (search grid word)
