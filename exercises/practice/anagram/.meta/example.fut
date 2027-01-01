import "lib/github.com/diku-dk/sorts/insertion_sort"

def lower (letter: u8): u8 =
  if letter >= 'A' && letter <= 'Z'
  then letter + 32
  else letter

def is_anagram [k] (subject: [k]u8) (candidate: [k]u8): bool =
  let lower_subject = map lower subject
  let lower_candidate = map lower candidate
  in
    lower_candidate != lower_subject && (insertion_sort (<) lower_candidate) == (insertion_sort (<) lower_subject)

def find_anagrams [n] [k] (subject: [k]u8) (candidates: [n][k]u8): [][k]u8 =
  filter (\candidate -> is_anagram subject candidate) candidates
