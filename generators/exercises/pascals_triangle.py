MAIN = """\
def main (count: i64): [count][count]i32 =
  rows count
"""


def gen_test_case(prop, description, inp, expected, f):
    count = inp["count"]
    if count == 0:
        expected = "empty([0][0]i32)"
    else:
        # Pad each row with zeros to make a lower triangular matrix.
        padded = [row + [0] * (count - len(row)) for row in expected]
        expected = "[" + ",\n--           ".join(map(str, padded)) + "]"
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f"-- input  {{ {count}i64 }}\n")
    f.write(f"-- output {{ {expected} }}\n\n")


def gen_main(f):
    f.write(MAIN)
