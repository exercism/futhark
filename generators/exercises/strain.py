PREDICATES = {
    "fn(x) -> true": ("all", "\\_ -> true"),
    "fn(x) -> false": ("none", "\\_ -> false"),
    "fn(x) -> x % 2 == 1": ("odd", "\\x -> x % 2 == 1"),
    "fn(x) -> x % 2 == 0": ("even", "\\x -> x % 2 == 0"),
    "fn(x) -> starts_with(x, 'z')": ("starts_with_z", "\\x -> x[0] == 'z'"),
    "fn(x) -> contains(x, 5)": ("contains_5", "any (== 5)"),
    "fn(x) -> x < 0": ("negative", "\\x -> x < 0"),
    "fn(x) -> is_vowel(x)": ("vowel", '\\x -> any (== x) "aeiouAEIOU"'),
}

# name -> (type of the list, type of the result, text for an empty result)
TYPES = {
    "all": ("[]i32", "[]i32", "empty([0]i32)"),
    "none": ("[]i32", "[]i32", "empty([0]i32)"),
    "odd": ("[]i32", "[]i32", "empty([0]i32)"),
    "even": ("[]i32", "[]i32", "empty([0]i32)"),
    "starts_with_z": ("[][]u8", "[][]u8", None),
    "contains_5": ("[][]i32", "[][]i32", None),
    "negative": ("[]f64", "[]f64", "empty([0]f64)"),
    "vowel": ("[]u8", "[]u8", '""'),
}

DUPLICATES = [3, 1, 2, 3, 3, 4, 1]

FLOATS = [1.5, -2.5, 0.0, -0.5, 4.0]


def extra_cases():
    return [
        {
            "description": "keeps duplicates in their original order",
            "property": "keep",
            "input": {"list": DUPLICATES, "predicate": "fn(x) -> x % 2 == 1"},
            "expected": [3, 1, 3, 3, 1],
        },
        {
            "description": "discards without reordering what remains",
            "property": "discard",
            "input": {"list": DUPLICATES, "predicate": "fn(x) -> x % 2 == 0"},
            "expected": [3, 1, 3, 3, 1],
        },
        {
            "description": "keeps floating-point numbers",
            "property": "keep",
            "input": {"list": FLOATS, "predicate": "fn(x) -> x < 0"},
            "expected": [-2.5, -0.5],
        },
        {
            "description": "discards floating-point numbers",
            "property": "discard",
            "input": {"list": FLOATS, "predicate": "fn(x) -> x < 0"},
            "expected": [1.5, 0.0, 4.0],
        },
        {
            "description": "discards vowels from a string",
            "property": "discard",
            "input": {"list": "Futhark is fun", "predicate": "fn(x) -> is_vowel(x)"},
            "expected": "Fthrk s fn",
        },
    ]


def pad(strings):
    # Arrays are regular, so strings in a list are padded to equal length.
    width = max(len(s) for s in strings)
    return [s.ljust(width) for s in strings]


def literal(values, empty):
    if len(values) == 0:
        return empty
    if isinstance(values, str):
        return f'"{values}"'
    if isinstance(values[0], str):
        return "[" + ", ".join(f'"{s}"' for s in values) + "]"
    return str(values)


def gen_test_case(prop, description, inp, expected, f):
    name, _ = PREDICATES[inp["predicate"]]
    _, _, empty = TYPES[name]
    values = inp["list"]
    if isinstance(values, str):
        pass
    elif len(values) > 0 and isinstance(values[0], str):
        width = max(len(s) for s in values)
        expected = [s.ljust(width) for s in expected]
        values = pad(values)
        empty = f"empty([0][{width}]u8)"
    elif len(values) > 0 and isinstance(values[0], list):
        empty = f"empty([0][{len(values[0])}]i32)"

    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}_{name}\n")
    f.write(f"-- input  {{ {literal(values, empty)} }}\n")
    f.write(f"-- output {{ {literal(expected, empty)} }}\n\n")


def gen_main(f):
    entries = []
    for prop in ["keep", "discard"]:
        for name, predicate in PREDICATES.values():
            list_type, result_type, _ = TYPES[name]
            entries.append(
                f"entry test_{prop}_{name} (list: {list_type}): {result_type} =\n"
                f"  {prop} ({predicate}) list\n"
            )
    f.write("\n".join(entries))
