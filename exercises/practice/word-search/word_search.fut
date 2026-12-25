type position = {row: i64, column: i64}

type location = {start: position, end: position}

type search_result = #found location | #not_found

def search [m] [n] [k] (grid: [m][n]u8) (word: [k]u8): search_result = ???
