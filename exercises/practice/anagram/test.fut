import "anagram"

-- no matches
-- ==
-- input  { "diaper" ["hello ", "world ", "pants "] }
-- output { empty([0][6]u8) }

-- detects two anagrams
-- ==
-- input  { "solemn" ["lemons", "cherry", "melons"] }
-- output { ["lemons", "melons"] }

-- does not detect anagram subsets
-- ==
-- input  { "good" ["dog "] }
-- output { empty([0][4]u8) }

-- detects anagram
-- ==
-- input  { "listen" ["google", "inlets", "banana"] }
-- output { ["inlets"] }

-- detects three anagrams
-- ==
-- input  { "allergy" ["gallery", "regally", "clergy ", "largely", "leading"] }
-- output { ["gallery", "regally", "largely"] }

-- detects multiple anagrams with different case
-- ==
-- input  { "nose" ["Eons", "ONES"] }
-- output { ["Eons", "ONES"] }

-- does not detect non-anagrams with identical checksum
-- ==
-- input  { "mass" ["last"] }
-- output { empty([0][4]u8) }

-- detects anagrams case-insensitively
-- ==
-- input  { "Orchestra" ["Carthorse", "radishes "] }
-- output { ["Carthorse"] }

-- detects anagrams using case-insensitive subject
-- ==
-- input  { "Orchestra" ["carthorse", "radishes "] }
-- output { ["carthorse"] }

-- detects anagrams using case-insensitive possible matches
-- ==
-- input  { "orchestra" ["Carthorse", "radishes "] }
-- output { ["Carthorse"] }

-- anagrams must use all letters exactly once
-- ==
-- input  { "tapper" ["patter"] }
-- output { empty([0][6]u8) }

-- words are not anagrams of themselves even if letter case is completely different
-- ==
-- input  { "BANANA" ["banana"] }
-- output { empty([0][6]u8) }

-- words other than themselves can be anagrams
-- ==
-- input  { "LISTEN" ["LISTEN", "Silent"] }
-- output { ["Silent"] }

-- does not combine letters of adjacent candidates
-- ==
-- input  { "listen" ["lis   ", "ten   ", "silent"] }
-- output { ["silent"] }

-- no candidates
-- ==
-- input  { "stop" empty([0][4]u8) }
-- output { empty([0][4]u8) }

def main [n] [k] (subject: [k]u8) (candidates: [n][k]u8): [][k]u8 =
  find_anagrams subject candidates
