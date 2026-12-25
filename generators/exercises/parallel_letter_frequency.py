import json


def extra_cases():
    return [
        {
            "description": "first and last letters and the characters around them",
            "property": "calculate_frequencies",
            "input": {"texts": ["@AZ[", "`az{"]},
            "expected": {"a": 2, "z": 2},
        },
    ]


def serialize_texts(texts):
    if texts == []:
        return "empty([0][0]u8)"
    width = max(len(text.encode()) for text in texts)
    if width == 0:
        return f"empty([{len(texts)}][0]u8)"
    rows = [text + " " * (width - len(text.encode())) for text in texts]
    return "[" + ", ".join(json.dumps(row, ensure_ascii=False) for row in rows) + "]"


def gen_test_case(prop, description, inp, expected, f):
    texts = serialize_texts(inp["texts"])
    counts = [expected.get(chr(ord("a") + i), 0) for i in range(26)]
    assert sum(counts) == sum(expected.values())
    counts = ", ".join(str(count) for count in counts)

    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- input  {{ {texts} }}\n")
    f.write(f"-- output {{ [{counts}] }}\n\n")


def gen_main(f):
    f.write("def main [m] [n] (texts: [m][n]u8): [26]i32 =\n")
    f.write("  calculate_frequencies texts\n")
