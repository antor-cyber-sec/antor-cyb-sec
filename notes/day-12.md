# Day 12: Linux File System (in Kali Linux)

## Networking revision
I revised all my networking notes once (days 1-10) and found my weak spots: ports 21/22/53, status codes 301/304/403, and the two jobs of TLS.

## What I learned
- Linux files are organized like floors of a building, starting at the root `/`.
- Important folders: `/home` (user files), `/etc` (settings), `/var` (logs), `/tmp` (temporary files), `/root` (the admin user's home).
- Path symbols: `.` current folder, `..` parent folder, `~` my home folder.

## Commands
| Command | What it does |
|---|---|
| `ls -l` | Detailed list |
| `ls -a` | Includes hidden files (names starting with a dot) |
| `mkdir` | Creates a folder |
| `touch` | Creates an empty file |
| `rm` | Deletes a file (no recycle bin) |
| `command --help` | Shows how to use a command |
| `ip a` | Shows my network addresses (like `ipconfig` on Windows) |

## Hands-on practice
All practice was done inside my own Kali Linux virtual machine (VMware, NAT network mode).
- Took a snapshot before starting.
- Explored `/`, `/etc` and `/var`.
- Created a `cyber-lab` folder with `notes`, `scripts` and `labs` inside.
## Quiz self-check
Score: 4/4

> Practice was done only in my own lab environment.
