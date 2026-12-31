let keep 't [n] (predicate: t -> bool) (list: [n]t): []t =
  let (_, result) = loop (i, result) = (0, []) while i < n do
    if predicate list[i]
    then (i + 1, result ++ [list[i]])
    else (i + 1, result)
  in
    result

let discard 't [n] (predicate: t -> bool) (list: [n]t): []t =
  keep (\x -> not (predicate x)) list
