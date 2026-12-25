type rational = {num: i32, den: i32}

type rational64 = {num: i64, den: i64}

def gcd (a: i32) (b: i32) : i32 =
  let (a, _) = loop (a, b) = (a, b) while b != 0 do
    (b, a % b)
  in
    i32.abs a

def gcd64 (a: i64) (b: i64) : i64 =
  let (a, _) = loop (a, b) = (a, b) while b != 0 do
    (b, a % b)
  in
    i64.abs a

def reduce (r: rational): rational =
  let d = gcd r.num r.den
  in
    if r.den < 0
    then {num = -r.num / d, den = -r.den / d}
    else {num = r.num / d, den = r.den / d}

def reduce64 (r: rational64): rational =
  let d = gcd64 r.num r.den
  in
    if r.den < 0
    then {num = i32.i64 (-r.num / d), den = i32.i64 (-r.den / d)}
    else {num = i32.i64 (r.num / d), den = i32.i64 (r.den / d)}

def promote (r: rational): rational64 =
  {num = i64.i32 r.num, den = i64.i32 r.den}

def add (r1: rational) (r2: rational): rational =
  let r1 = promote r1
  let r2 = promote r2
  in
    reduce64 {num = r2.den * r1.num + r1.den * r2.num, den = r1.den * r2.den}

def sub (r1: rational) (r2: rational): rational =
  let r1 = promote r1
  let r2 = promote r2
  in
    reduce64 {num = r2.den * r1.num - r1.den * r2.num, den = r1.den * r2.den}

def mul (r1: rational) (r2: rational): rational =
  let r1 = promote r1
  let r2 = promote r2
  in
    reduce64 {num = r1.num * r2.num, den = r1.den * r2.den}

def div (r1: rational) (r2: rational): rational =
  let r1 = promote r1
  let r2 = promote r2
  in
    reduce64 {num = r1.num * r2.den, den = r1.den * r2.num}

def abs (r: rational): rational =
  reduce {num = i32.abs r.num, den = i32.abs r.den}

def exprational (r: rational) (n: i32): rational =
  let r = if n >= 0 then reduce r else reduce {num = r.den, den = r.num}
  let n = i32.abs n
  in
    {num = r.num ** n, den = r.den ** n}

def expreal (x: f64) (r: rational): f64 =
  x ** ((f64.i32 r.num) / (f64.i32 r.den))
