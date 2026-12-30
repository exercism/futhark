def extra_cases():
    return [
        {
            "description": "Orange, orange, red and gold",
            "property": "labelDecoder",
            "input": {"colors": ["orange", "orange", "red", "gold"]},
            "expected": {"value": 3.3, "unit": "kiloohms", "tolerance": "±5%"},
        },
        {
            "description": "Orange, orange, green and silver",
            "property": "labelDecoder",
            "input": {"colors": ["orange", "orange", "green", "silver"]},
            "expected": {"value": 3.3, "unit": "megaohms", "tolerance": "±10%"},
        },
        {
            "description": "White, white, violet and green",
            "property": "labelDecoder",
            "input": {"colors": ["white", "white", "violet", "green"]},
            "expected": {"value": 990, "unit": "megaohms", "tolerance": "±0.5%"},
        },
        {
            "description": "White, white, grey and blue",
            "property": "labelDecoder",
            "input": {"colors": ["white", "white", "grey", "blue"]},
            "expected": {"value": 9.9, "unit": "gigaohms", "tolerance": "±0.25%"},
        },
        {
            "description": "Brown, black, yellow and gold",
            "property": "labelDecoder",
            "input": {"colors": ["brown", "black", "yellow", "gold"]},
            "expected": {"value": 100, "unit": "kiloohms", "tolerance": "±5%"},
        },
    ]


def gen_test_case(prop, description, inp, expected, f):
    colors = " ".join(inp["colors"])
    value = expected["value"]
    unit = expected["unit"]
    if "tolerance" in expected:
        tolerance = expected["tolerance"]
        label = f"{value} {unit} {tolerance}"
    else:
        label = f"{value} {unit}"

    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input {{ "{colors}" }}\n')
    f.write(f'-- output {{ "{label}" }}\n\n')


def gen_main(f):
    f.write("def main (colors: []u8): []u8 =\n")
    f.write("  label_decoder colors\n")
