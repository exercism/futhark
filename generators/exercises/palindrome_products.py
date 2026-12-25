def serialize(factors):
    if factors == []:
        return "empty([0][2]i32)"
    pairs = [f"[{a}, {b}]" for a, b in sorted(factors)]
    return "[" + ", ".join(pairs) + "]"


def gen_test_case(prop, description, inp, expected, f):
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- entry: test_{prop}\n")
    f.write(f'-- input  {{ {inp["min"]} {inp["max"]} }}\n')
    if "error" in expected:
        f.write("-- error: Error*\n\n")
    else:
        value = expected["value"] or 0
        factors = serialize(expected["factors"])
        f.write(f"-- output {{ {value} {factors} }}\n\n")


def gen_main(f):
    f.write("entry test_smallest (min: i32) (max: i32): (i32, [][2]i32) =\n")
    f.write("  smallest min max\n\n")
    f.write("entry test_largest (min: i32) (max: i32): (i32, [][2]i32) =\n")
    f.write("  largest min max\n")
