def extra_cases():
    return [
        {
            "description": "Reduce zero with a negative denominator",
            "property": "reduce",
            "input": {"r": [0, -6]},
            "expected": [0, 1],
        },
        {
            "description": "Reduce a rational number with a negative "
            "numerator and denominator to lowest terms",
            "property": "reduce",
            "input": {"r": [-4, -6]},
            "expected": [2, 3],
        },
        {
            "description": "Add two rational numbers with a large "
            "common denominator",
            "property": "add",
            "input": {"r1": [1, 100000], "r2": [1, 100000]},
            "expected": [1, 50000],
        },
        {
            "description": "Subtract two rational numbers with large "
            "denominators that share a factor",
            "property": "sub",
            "input": {"r1": [1, 60000], "r2": [1, 90000]},
            "expected": [1, 180000],
        },
        {
            "description": "Multiply two rational numbers with large "
            "factors that cancel",
            "property": "mul",
            "input": {"r1": [1000000000, 3], "r2": [9, 1000000000]},
            "expected": [3, 1],
        },
        {
            "description": "Divide two rational numbers with large "
            "factors that cancel",
            "property": "div",
            "input": {"r1": [1000000000, 3], "r2": [-1000000000, 7]},
            "expected": [-7, 3],
        },
    ]


BINARY = ["add", "sub", "mul", "div"]
UNARY = ["abs", "reduce"]


def gen_test_case(prop, description, inp, expected, f):
    def rational(r):
        return f"{r[0]} {r[1]}"

    if prop in BINARY:
        args = f"{rational(inp['r1'])} {rational(inp['r2'])}"
    elif prop in UNARY:
        args = rational(inp["r"])
    elif prop == "exprational":
        args = f"{rational(inp['r'])} {inp['n']}"
    else:
        args = f"{float(inp['x'])} {rational(inp['r'])}"

    if prop == "expreal":
        result = f"{expected}"
    else:
        result = rational(expected)

    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f"-- input  {{ {args} }}\n")
    f.write(f"-- output {{ {result} }}\n\n")


def gen_main(f):
    for prop in BINARY:
        f.write(f"entry test_{prop} (a1: i32) (b1: i32) (a2: i32) (b2: i32)")
        f.write(": (i32, i32) =\n")
        f.write(f"  let r = {prop} {{num = a1, den = b1}} {{num = a2, den = b2}}\n")
        f.write("  in (r.num, r.den)\n\n")

    for prop in UNARY:
        f.write(f"entry test_{prop} (a: i32) (b: i32): (i32, i32) =\n")
        f.write(f"  let r = {prop} {{num = a, den = b}}\n")
        f.write("  in (r.num, r.den)\n\n")

    f.write("entry test_exprational (a: i32) (b: i32) (n: i32): (i32, i32) =\n")
    f.write("  let r = exprational {num = a, den = b} n\n")
    f.write("  in (r.num, r.den)\n\n")

    f.write("entry test_expreal (x: f64) (a: i32) (b: i32): f64 =\n")
    f.write("  expreal x {num = a, den = b}\n")
