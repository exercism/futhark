import json

MAIN = """\
local def encode (result: search_result): [4]i32 =
  match result
    case #found {start, end} ->
      map i32.i64 [start.row, start.column, end.row, end.column]
    case #not_found -> [0, 0, 0, 0]

def main (grid: [][]u8) (word: []u8): [4]i32 =
  encode (search grid word)
"""

# Every letter is different, so each word can only be found in one place.
LETTERS = ["abcdef", "ghijkl", "mnopqr", "stuvwx"]


def found(start_column, start_row, end_column, end_row):
    return {
        "start": {"column": start_column, "row": start_row},
        "end": {"column": end_column, "row": end_row},
    }


def extra(description, word, expected):
    return {
        "description": description,
        "property": "search",
        "input": {"grid": LETTERS, "wordsToSearchFor": [word]},
        "expected": {word: expected},
    }


def extra_cases():
    return [
        extra(
            "Should locate a left to right word that fills the last row",
            "stuvwx",
            found(1, 4, 6, 4),
        ),
        extra(
            "Should locate a right to left word that fills the first row",
            "fedcba",
            found(6, 1, 1, 1),
        ),
        extra(
            "Should locate a top to bottom word that fills the first column",
            "agms",
            found(1, 1, 1, 4),
        ),
        extra(
            "Should locate a bottom to top word that fills the last column",
            "xrlf",
            found(6, 4, 6, 1),
        ),
        extra(
            "Should locate a top left to bottom right word from corner to border",
            "ahov",
            found(1, 1, 4, 4),
        ),
        extra(
            "Should locate a bottom right to top left word from corner to border",
            "xqjc",
            found(6, 4, 3, 1),
        ),
        extra(
            "Should locate a bottom left to top right word from corner to border",
            "snid",
            found(1, 4, 4, 1),
        ),
        extra(
            "Should locate a top right to bottom left word from corner to border",
            "fkpu",
            found(6, 1, 3, 4),
        ),
        extra(
            "Should not wrap around diagonally to find a word",
            "els",
            None,
        ),
        extra(
            "Should not locate a word that continues beyond the grid",
            "stuvwxy",
            None,
        ),
        extra(
            "Should locate a word of a single letter",
            "p",
            found(4, 3, 4, 3),
        ),
    ]


def serialize(value):
    return json.dumps(value)


# The (grid, word) pairs that already have a test.
tested = set()


# `search` takes a single word, so a case that searches for several words
# becomes one test per word.
# Most canonical cases repeat the words of earlier cases, and add a new one.
# A word that has already been searched for in the same grid is skipped.
def gen_test_case(prop, description, inp, expected, f):
    grid = inp["grid"]
    words = []
    for word in inp["wordsToSearchFor"]:
        key = serialize([grid, word])
        if key not in tested:
            tested.add(key)
            words.append(word)

    for word in words:
        location = expected[word]
        if location is None:
            output = [0, 0, 0, 0]
        else:
            start = location["start"]
            end = location["end"]
            output = [start["row"], start["column"], end["row"], end["column"]]
        if len(words) == 1:
            f.write(f"-- {description}\n")
        else:
            f.write(f"-- {description}: {word}\n")
        f.write("-- ==\n")
        f.write(f"-- input  {{ {serialize(grid)} {serialize(word)} }}\n")
        f.write(f"-- output {{ {output} }}\n\n")


def gen_main(f):
    f.write(MAIN)
