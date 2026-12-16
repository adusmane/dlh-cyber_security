# Buffer Overflow / Process Memory

## `read_write_heap.py`

Finds an ASCII string in the heap of a running process and overwrites it in place by
reading `/proc/<pid>/maps` (to locate `[heap]`) and writing through `/proc/<pid>/mem`.

```bash
sudo ./read_write_heap.py <pid> <search_string> <replace_string>
```

How it works:

1. Validates the arguments (exactly three; the PID must be numeric and exist in `/proc`).
2. Parses `/proc/<pid>/maps` for the `[heap]` address range.
3. Reads that region, finds the **first** occurrence of the search string and writes the
   replacement there, padding with `\x00` bytes when it is shorter.
4. Exits with an error message and status 1 on bad input, a missing process or heap,
   or insufficient permissions.

Limitations:

- The replacement cannot be longer than the search string.
- Only the first match is replaced, and only ASCII strings are supported.
- Status lines (`[+] Found ...`) are printed only when the replacement is shorter than the
  search string.
- Needs root (or `ptrace` permission) to write to another process's memory.

## `Buffer_Overflow_Attacks_Report (2).pdf`

Written report on buffer overflow attacks that accompanies the exercise.

Use only on processes you own, in a lab environment.
