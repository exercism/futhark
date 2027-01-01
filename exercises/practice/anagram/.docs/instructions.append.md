# Instructions append

## Sorting package

One way to solve this exercise is to sort the letters of each word, but sorting isn't built into the standard library.
If you choose that approach, you can use the [sorts package](https://github.com/diku-dk/sorts).

Add the package to your solution by running the following commands in the solution directory:

```shell
futhark pkg add github.com/diku-dk/sorts
futhark pkg sync
```

Then, import your [desired sorting algorithm](https://github.com/diku-dk/sorts/tree/master/lib/github.com/diku-dk/sorts) via:

```futhark
import "lib/github.com/diku-dk/sorts/<sorting algorithm>"
```
