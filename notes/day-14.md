# Day 14: Searching and Text Tools (find, grep, pipes)

## What I learned
- `find` searches for files and folders by name or type.
- `grep` searches for **text inside** files. (I mixed this up before: `find` looks for files, `grep` looks inside them.)
- `>` writes to a file and replaces the old content. `>>` adds to the end of the file.
- A pipe `|` sends the output of one command into another command.

## Commands
| Command | What it does |
|---|---|
| `find ~ -name "fruits.txt"` | Finds a file by name in my home folder |
| `find ~ -name "*.txt"` | Finds all files ending in .txt |
| `find ~/linux-test -type f` | Lists only files (not folders) |
| `grep "word" file` | Shows lines that contain the word |
| `grep -i` / `-n` / `-c` | Ignore case / show line numbers / count matching lines |
| `ls -l /etc \| head -5` | Shows only the first 5 lines |
| `cat file \| wc -l` | Counts the lines in a file (`-l` is a lowercase L) |
| `ps aux \| grep sleep` | Finds a process by name |
| `command 2>/dev/null` | Hides error messages such as "Permission denied" |

## Hands-on practice
All practice was done in my Kali Linux virtual machine.
- Created `fruits.txt` with `>` and then `>>`, then added a line "Apple".
- `grep "apple"` matched 2 lines. `grep -i "apple"` matched 3 lines, because `-i` also finds the capital "Apple".
- `grep -n "an"` showed `2:banana`. `grep -c "a"` returned 3 (it counts lines, not letters).
- `find /etc -name "hosts"` found `/etc/hosts` and printed "Permission denied" for private folders such as `/etc/ssl/private`, because a normal user cannot enter them.
- `cat /etc/passwd | wc -l` showed 34 lines (accounts). `grep` on my own user line showed an `x` in the password field, which means the password hash is stored in `/etc/shadow`.
- Found a background `sleep` process with `ps aux | grep sleep` (the second line was the `grep` command itself) and stopped the right PID with `kill`. `jobs` showed "Terminated".
- Mini challenge: `find ~ -name "*.txt"` listed 6 files in my home folder.

## Mistakes I made and what I learned
- Spaces split a command into pieces. A space inside `"* .txt"` or `"fruits.txt "` made `find` search for the wrong name.
- Options such as `-type f` must stay outside the quotes.
- I typed `wc -1` (the number one) instead of `wc -l` (a lowercase L, for lines).
- Without `-name`, `find` treats every word as a place to search, so it listed my whole home folder.
- The order matters: `echo "text" >> file`. Writing `>>` first created a wrong file.

## Quiz self-check
Score: 4 / 4

> All practice was done in my own lab environment.
