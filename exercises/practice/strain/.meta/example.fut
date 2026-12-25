def keep 't [n] (predicate: t -> bool) (list: [n]t): []t =
  let flags = map (\x -> i64.bool (predicate x)) list
  -- The position each kept element will have in the result, plus one.
  let positions = scan (+) 0 flags
  let indices = map2 (\flag position -> if flag == 1 then position - 1 else -1) flags positions
  -- scatter ignores the indices that are out of bounds.
  in take (i64.sum flags) (scatter (copy list) indices list)

def discard 't [n] (predicate: t -> bool) (list: [n]t): []t =
  keep (\x -> !(predicate x)) list
