# Day 17: Bash Conditions, Loops and Arguments

## What I learned
- `if [ condition ]; then ... else ... fi` makes a script choose between two paths. `fi` closes the `if`.
- Inside `[ ]` there must be a space after `[` and before `]`, and around the comparison. This is the opposite of variable assignment, where `name="Antor"` has no spaces around `=`.
- Number comparison operators: `-eq`, `-ne`, `-gt`, `-lt`, `-ge`, `-le`. `-ge` means "greater than or equal", so 18 counts as Adult.
- `[ -f "$1" ]` checks that a regular file with that name exists. It does not check if the file is readable (`-r`) or if it is a folder (`-d`).
- `$1` is the first argument given to a script, for example `./file-check.sh age.sh`.
- `for i in 1 2 3 4 5; do ... done` repeats a command for each value.
- A secondary `>` prompt in the terminal means Bash is waiting for more input (an open quote or an unclosed `if`).
- Tab completion avoids typing mistakes in file names.

## Commands practiced
`nano`, `chmod +x`, `./script.sh`, `read -p`, `if/else/fi`, `[ -f ]`, `$1`, `for ... do ... done`, `date`, `whoami`, `pwd`, `find`, `wc -l`, `touch`, `cp`, `ls`

## My results
- `sysinfo.sh` prints the date, time, user (`nxt`), current folder (`/home/nxt/bash-practice`) and the number of `.txt` files (2, after I created `a.txt` and `b.txt`). This finishes the Day 16 mini project.
- `age.sh`: input `10` printed `Minor`, input `18` printed `Adult`, input `25` printed `Adult`.
- `file-check.sh`: `./file-check.sh age.sh` printed the "found" message, `./file-check.sh report.sh` printed the "not found" message.
- `loop.sh` printed `Day 1` to `Day 5`.

## Mistakes I made and fixed
- Typed `["$age" -ge 18]` without spaces inside the brackets.
- Forgot `fi`, so the shell kept waiting with a `>` prompt.
- In `read -p "..." 10` I put a number where the variable name (`age`) should be.
- Wrote `-ge` with no number after it, so the test was incomplete.
- Typo `./file-chek.sh` and `./ag4e` gave `No such file or directory`. Fix: use Tab completion.
- Wrote `for f in * .sh` with a space, so Bash treated `*` and `.sh` as two items and printed a stray `.sh`. The correct pattern is `*.sh`.
- The same space mistake appeared earlier in `find . -name "* .txt"` (the count was 0).

## Error tests on a copy (`broken.sh`)
- Removing `fi` gave: `syntax error: unexpected end of file from 'if' command on line 3`.
- Removing the space after `[` gave: `[50: command not found`. The script then printed `Minor` for age 50, a wrong answer, because the failed test made the `else` branch run. Lesson: a script can print a wrong result even when it shows an error, so always read the error message.

## Questions I still have
- How do `while` loops work?
- How can a script check several conditions at once (`elif`, `&&`, `||`)?
- How can a script handle a missing argument (when `$1` is empty)?

## Quiz score
1.5 / 4. I forgot some answers because I answered a day late.

## Review after the quiz (things I forgot)
- Space rules differ because `name="Antor"` is a single word, while `[` is itself a command and `]` is its last argument, so every part inside needs spaces around it.
- `"$n" -gt 10` means "greater than 10"; `-ge` means "greater than or equal".
- In `./check_file.sh test.txt`, `$1` is `test.txt`.
- `do` starts the repeated block of a `for` loop and `done` ends it.
