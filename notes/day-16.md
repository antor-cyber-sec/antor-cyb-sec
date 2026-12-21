# Day 16: Bash Scripting

## What I learned
- A Bash script is a text file with commands that run in order, like a written recipe.
- The first line `#!/bin/bash` (shebang) tells the system to run the file with Bash.
- `echo` prints text; a variable stores a value and is read with `$`, e.g. `name="Antor"` then `echo "Hi $name"`.
- No spaces around `=` in a variable assignment. `name = "Antor"` fails with `command not found`.
- `read -p "Prompt: " name` takes input from the user.
- Double quotes `"..."` expand variables; single quotes `'...'` print text exactly as written.
- To run a script: write it (`nano hello.sh`), give execute permission (`chmod +x hello.sh`), run it (`./hello.sh`).

## Commands I practiced
`nano`, `chmod +x`, `./script.sh`, `echo`, `read -p`, `date`, `whoami`, `pwd`, `find`, `wc -l`, `mkdir`, `cd`, `rmdir`, `mv`

## My results
- Created `hello.sh` in `~/bash-practice`. Running `./hello.sh` before `chmod +x` gave `Permission denied`. After `chmod +x` it printed: `its my first bash scripting`.
- Practiced variables (`name`, `Goal`) in the terminal and compared double vs single quotes: `echo "welcome $name"` printed `welcome Antor`, `echo 'welcome $name'` printed `welcome $name`.
- `name ="Antor"` and `name = "Antor"` both gave `bash: name: command not found`.
- `date`, `whoami`, `pwd` worked. My `.txt` count printed `0` because of a space inside the quotes in the `find` pattern, so the mini project (`sysinfo.sh`) is **not finished yet**.

## Mistakes I made and fixed
- Space inside names: `mkdir ~/bash practices` created two folders and `cd` gave `too many arguments`. Use `-` or `_` in names.
- Typed `$$` instead of `&&`. `$$` is the shell's process ID; `&&` runs the next command only if the first one succeeds.
- `mkdir` failed with `File exists` when the folder was already created; `mkdir -p` avoids this.
- A trailing space got saved in a filename (`'hello.sh '`), so `chmod +x hello.sh` failed with `No such file`.
- Typed `#name` instead of `$name`, and `$current-city` instead of `$current_city` (a hyphen is not allowed in variable names).
- Forgot a closing quote, which left the shell waiting with a `>` prompt (Ctrl+C to cancel).
- Used `print(...)` (Python style); in Bash it is `echo`.

## Questions I still have
- How do `if` conditions and loops work in Bash?
- How do I pass arguments to a script?

## Quiz score
2.5 / 4. Main weakness: not answering every part of the question.
