# Day 15: Packages with apt

## What I learned
- A package is a piece of software bundled with the files it needs. A repository is the store that holds packages. `apt` is the package manager that installs, updates and removes them.
- Installing software changes the whole system, so it needs `sudo`.
- I only install from the official Kali repositories and check a package with `apt show` first.
- `sudo apt update` refreshes the list of available packages (it installs nothing). `sudo apt install name` installs a package.

## Commands
| Command | What it does |
|---|---|
| `sudo apt update` | Refreshes the list of available packages |
| `apt show name` | Shows details of a package |
| `sudo apt install name` | Installs a package |
| `sudo apt remove name` | Removes a package |
| `apt list --installed \| grep name` | Checks whether a package is installed |

## Hands-on practice
All practice was done in my Kali Linux virtual machine.
- Installed `tree` (version 2.3.2-1, 63.7 kB). It was downloaded from the official Kali repository (http.kali.org).
- The system showed "Not Upgrading: 459", which means 459 packages have newer versions. I did not run `apt upgrade`, because it changes many packages at once.
- Verified with `apt list --installed | grep tree`. It printed two lines: `tree` and `libhtml-tree-perl`. `grep` shows every line that contains the word "tree", so it also found another package with "tree" in its name.
- The system also suggested `sudo apt autoremove` for a package that is no longer needed (`iucode-tool`). I have not run it.
- Ran `sudo apt update`. The last line said: (write what you saw)
- `apt show tree` showed Version: (write it) and a short description.
- Ran `tree` on my test folder and it drew the folder structure.
- Removed it with `sudo apt remove tree`. Then `tree` said "command not found".


## Quiz self-check
Score: 3 / 4
- I mixed up the names: `sudo apt update` refreshes the list, `sudo apt install` installs software.
- I explained the pipe but forgot to say what `grep` does: it keeps only the lines that contain the word.

> All practice was done in my own lab environment.
