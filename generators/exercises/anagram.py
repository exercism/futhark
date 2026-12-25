import json


def extra_cases():
    return [
        {
            "description": "does not combine letters of adjacent candidates",
            "property": "findAnagrams",
            "input": {"subject": "listen", "candidates": ["lis", "ten", "silent"]},
            "expected": ["silent"],
        },
        {
            "description": "no candidates",
            "property": "findAnagrams",
            "input": {"subject": "stop", "candidates": []},
            "expected": [],
        },
    ]


def matrix(words, width):
    rows = [word.ljust(width) for word in words if len(word) <= width]
    if not rows:
        return f"empty([0][{width}]u8)"
    return "[" + ", ".join(json.dumps(row) for row in rows) + "]"


def gen_test_case(prop, description, inp, expected, f):
    subject = inp["subject"]
    width = len(subject)
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{subject}" {matrix(inp["candidates"], width)} }}\n')
    f.write(f"-- output {{ {matrix(expected, width)} }}\n\n")


def gen_main(f):
    f.write("def main [n] [k] (subject: [k]u8) (candidates: [n][k]u8): [][k]u8 =\n")
    f.write("  find_anagrams subject candidates\n")
