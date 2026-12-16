# Day 13: Revision and Self-Exams

## What I did
- Revised my networking notes (days 1-10) and my Linux basics, then tested myself closed-book.
- Took a written networking exam and a Linux test (written questions plus hands-on tasks in my Kali Linux virtual machine).

## Results
| Test | Score |
|---|---|
| Networking written exam (questions 1-9) | 5.5 / 9 |
| Linux test: written part (permissions, users, processes) | 9 / 10 |
| Linux test: hands-on part in Kali | 4.5 / 5 |
| **Linux test total** | **13.5 / 15** |

## What I know well
- File permissions: reading rwx, chmod with numbers (700, 644, 754), `chmod u+x`.
- `sudo` and why working as root all the time is risky.
- Processes: `ps aux`, `top`, PIDs, `&`, `jobs`, `pgrep`, `kill`.
- Ports, DNS and the main HTTP status codes.

## My weak spots
**Networking**
- The private range 172.16.x.x to 172.31.x.x.
- DNS translates a **name to an IP** (not just "an IP").
- The order of the TCP handshake: SYN, SYN-ACK, ACK.
- 200 means OK. GET is a request method, not a status.
- How to troubleshoot: ping the gateway, then 8.8.8.8, then test DNS.
- DNS is the very first step when I type a website name.

**Linux** 
- `chown`: the owner is in column 3 and the group in column 4 of `ls -l`.
- A user is an account; a group is a set of users that share permissions. `id` shows my UID, GID and groups.
- `/etc/shadow` stores password **hashes**, not plain passwords.
- I mixed up `grep` (searches for text inside files) and `apt` (the package manager).
- I read an `r` as a `w` once. Lesson: read the output character by character and count the parts of a question before answering.

## Hands-on in Kali
All work was done inside my own lab.
- Created `~/linux-test`. New files started with `-rw-rw-r--`.
- `chmod 700 script.sh` gave `-rwx------`. `chmod 644` gave `-rw-r--r--`.
- Ran a small script after `chmod u+x` and it printed "Hello Kali".
- `ls -l /etc/shadow` showed `-rw-r----- root shadow`. A normal user cannot read it, so `cat` gives "Permission denied".
- Started `sleep 300 &` (PID 17495), found it with `pgrep sleep`, stopped it with `kill`, and `jobs` showed "Terminated".
- A typo (`test.txt]`) created a file with `]` in its name. Linux accepts almost any character in a file name, so typos can silently create the wrong file.

## Next
Searching with `find` and `grep`, pipes, installing software with `apt`, then Bash scripting.

> All practice was done in my own lab environment (Kali Linux virtual machine).
