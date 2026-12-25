# Instructions append

## Implementation

Each rational number is a record with two `i32` fields, its numerator `num` and its denominator `den`:

```futhark
type rational = {num: i32, den: i32}
```

For example, `{num = 3, den = 4}` is the rational number three quarters.

Every function that returns a rational number returns it reduced to lowest terms, with a positive denominator.
The arguments are not necessarily reduced.

`exprational r n` raises the rational number `r` to the integer power `n`.
`expreal x r` raises the real number `x` to the rational power `r`.
