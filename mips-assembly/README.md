# MIPS Assembly Exercises

Short MIPS32 programs that run in the **MARS** or **QtSPIM** simulators.

| File | What it does | Techniques |
|---|---|---|
| [`array-sum.asm`](array-sum.asm) | Sums a 10-element integer array and prints the result | `la` / `lw`, pointer increment, loop with counter |
| [`count-greater-than.asm`](count-greater-than.asm) | Counts how many array elements are greater than 3 | `bgt` branching, array traversal |
| [`divisible-by-9.asm`](divisible-by-9.asm) | Reads an integer, sums its digits and checks divisibility by 9 | `div` + `mfhi` for remainders, string output via syscall |
| [`palindrome-number.asm`](palindrome-number.asm) | Reads an integer, reverses it digit by digit and prints `1` if it is a palindrome, otherwise `0` | `mult` / `mflo`, digit reversal |

## Running

1. Open a `.asm` file in [MARS](https://dpetersanderson.github.io/) (or QtSPIM).
2. Assemble it (**F3**) and run it (**F5**).
3. Programs that read input ask for an integer in the Run I/O console.

Syscalls used: `1` (print int), `4` (print string), `5` (read int), `10` (exit).
