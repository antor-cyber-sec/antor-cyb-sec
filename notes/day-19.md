# Day 19: Bash Tasks Rewritten in Python

## What I learned
- On this Kali VM the command is `python3` (plain `python` is not found).
- Running `./script.py` without a first line `#!/usr/bin/env python3` makes Bash read the file, which gives a Bash error (`syntax error near unexpected token '('`). Either add the shebang and `chmod +x`, or run `python3 script.py`.
- `input()` always returns text. `int()` converts it to a number, and typing letters into `int(input(...))` raises `ValueError`.
- Python uses `:` and indentation instead of `then ... fi` and `do ... done`.
- `sys.argv` is the list of command-line words: `sys.argv[0]` is the script name, `sys.argv[1]` is the first argument (like `$1` in Bash), and every item is a string. `len(sys.argv) < 2` means no argument was given.
- `sys.exit(1)` stops a script with an error code; `os.path.isfile(path)` checks that a regular file exists.
- `subprocess.run([...])` with a list passes every word as plain data. Building one string and using `shell=True` lets characters like `;` start a second command (command injection). I tested this only on my own VM with `echo` and `date`.
- A return code of `0` means a command succeeded.

## My results
- `age.py`: inputs `10` and `11` printed `child`; `18` and `25` printed `Adult`; typing letters raised `ValueError: invalid literal for int()`.
- `score.py`: `85` and `80` printed `A+`, `60` printed `B`, and `50`, `30`, `14` printed `C or F` (I tested the boundaries 80 and 60).
- `countdown.py` printed `5 4 3 2 1 Go!`.
- `args.py` printed a usage message with no argument and `Hello nxt` with `nxt`. `python3 args.py nxt 123 hello` printed `['args.py', 'nxt', '123', 'hello']`.
- `filecheck.py age.py` printed `File exist`.
- `pingcheck.py 127.0.0.1` printed `up`; `pingcheck.py no-such-host.invalid` printed `down`.
- `t.py`: typing `5` gave `<class 'str'>` and `x + x` printed `55`.
- Injection demo: the list form printed `hello;date` literally. The shell-string form failed on `echohello` (I forgot a space), but `date` still ran as a second command because of the `;`.

## Mistakes and notes
- Typed `python age.py` (not found) instead of `python3 age.py`.
- Ran `./age.py` without a shebang and got a Bash syntax error.
- Typed a number at the shell prompt while no program was waiting for input (`11: command not found`).
- Wrong order `python nxt args`; the correct order is `python3 script.py argument`.
- Typos: `cd.` without a space, and `python.practice` instead of `python-practice`, which renamed a file instead of moving it. I will use Tab completion.
- Forgot the space after `echo` when joining strings in the injection demo.

## Not finished
- `pingcheck.sh` with the empty-argument check.
- Testing `filecheck.py` with a missing file and with no argument.
- Breaking a copy of a script on purpose (Day 18 error tests).

## Quiz note
I answered the Day 19 quiz with outside help, so I did not count a score. I then verified the `input()`, `sys.argv`, `ping` return code and list-versus-string `subprocess` answers myself by running the tests above.

## Questions I still have
- How do I read a file line by line in Python?
- How do I run a command and read its output in Python?
