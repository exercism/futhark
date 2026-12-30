import "resistor_color_tolerance"

-- Orange, orange, black and red
-- ==
-- input { "orange orange black red" }
-- output { "33 ohms ±2%" }

-- Blue, grey, brown and violet
-- ==
-- input { "blue grey brown violet" }
-- output { "680 ohms ±0.1%" }

-- Red, black, red and green
-- ==
-- input { "red black red green" }
-- output { "2 kiloohms ±0.5%" }

-- Green, brown, orange and grey
-- ==
-- input { "green brown orange grey" }
-- output { "51 kiloohms ±0.05%" }

-- Only one band
-- ==
-- input { "black" }
-- output { "0 ohms" }

-- Orange, orange, yellow, black and brown
-- ==
-- input { "orange orange yellow black brown" }
-- output { "334 ohms ±1%" }

-- Red, green, yellow, yellow and brown
-- ==
-- input { "red green yellow yellow brown" }
-- output { "2.54 megaohms ±1%" }

-- Blue, grey, white, brown and brown
-- ==
-- input { "blue grey white brown brown" }
-- output { "6.89 kiloohms ±1%" }

-- Violet, orange, red and grey
-- ==
-- input { "violet orange red grey" }
-- output { "7.3 kiloohms ±0.05%" }

-- Brown, red, orange, green and blue
-- ==
-- input { "brown red orange green blue" }
-- output { "12.3 megaohms ±0.25%" }

-- Brown, black, brown, yellow and violet
-- ==
-- input { "brown black brown yellow violet" }
-- output { "1.01 megaohms ±0.1%" }

-- Brown, black, red and red
-- ==
-- input { "brown black red red" }
-- output { "1 kiloohms ±2%" }

-- Orange, orange, red and gold
-- ==
-- input { "orange orange red gold" }
-- output { "3.3 kiloohms ±5%" }

-- Orange, orange, green and silver
-- ==
-- input { "orange orange green silver" }
-- output { "3.3 megaohms ±10%" }

-- White, white, violet and green
-- ==
-- input { "white white violet green" }
-- output { "990 megaohms ±0.5%" }

-- White, white, grey and blue
-- ==
-- input { "white white grey blue" }
-- output { "9.9 gigaohms ±0.25%" }

-- Brown, black, yellow and gold
-- ==
-- input { "brown black yellow gold" }
-- output { "100 kiloohms ±5%" }

def main (colors: []u8): []u8 =
  label_decoder colors
