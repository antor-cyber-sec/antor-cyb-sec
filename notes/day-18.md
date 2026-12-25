# Day 18: Bash elif, while and Argument Checks

## What I learned
- `elif` means "else if": it is checked only when the earlier `if` condition was false. Only one branch runs, and a single `fi` closes the whole block.
- `while [ condition ]; do ... done` repeats while the condition is true. Something inside must change the condition, for example `i=$((i-1))`, otherwise the loop runs forever (stop it with Ctrl+C).
- `[ -z "$1" ]` is true when `$1` is empty, which means no argument was given.
- `exit 1` stops the script immediately. Exit code `0` means success and a non-zero code means a problem; I choose it in the script.
- `ping -c 1 host` sends one packet, `> /dev/null` hides its output, and an `if` can test whether a command succeeded.

## Commands and scripts practiced
`elif`, `while`, `$((...))`, `-z`, `exit`, `read -p`, `chmod +x`, `nano`

## My results
- `elife.sh`: input `100` printed `A+`, input `10` printed `C or F` (I did not test `60` or `85`).
- `while.sh` printed `5 4 3 2 1 Go!`.
- `argu.sh` with no argument printed `usage of argu.sh` and stopped; `./argu.sh nxt` printed `Hello nxt`.
- `pingcheck.sh` is written, but I have not run it yet and it does not check for an empty `$1` yet.

## Mistakes and notes
- I forgot `chmod +x` on `while.sh` and got `Permission denied`; fixed with `chmod +x while.sh`.
- Small typos: `you score` instead of `your score` in a prompt, and extra spaces in the `ping` line (harmless, but worth cleaning).

## Not finished
- Run `pingcheck.sh` on `127.0.0.1` and add the empty-argument check.
- Break a copy of a script on purpose (remove `done`, remove the quotes around `$1`) and read the errors.

## Questions I still have
- How can a script check two conditions together (`&&`, `||`)?
- How do I loop over the lines of a file?

## Quiz score
2.0 / 4. I skipped the review question about spaces inside `[ ]`.

## Review after the quiz
- `elif` is "else if", not "or".
- `-z "$1"` is true when no argument is given.
- `exit 1` is chosen by me in the script; `1` means a problem and `0` means success.
- Inside `[ ]` every part needs spaces because `[` is a command and `]` is its last argument.
