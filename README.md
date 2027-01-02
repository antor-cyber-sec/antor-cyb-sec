# Antor's Cybersecurity Learning Journey

> Learning in public: from zero to Bug Bounty Hunter and Purple Teamer.

## About me
I am learning cybersecurity from zero, studying about 2 hours every day. My long-term goals are to become a professional **Bug Bounty Hunter** and a **Purple Teamer** (Red Team + Blue Team), with a focus on **AI Purple Teaming** (testing and defending AI systems).

I write every lesson in my own words and practice it hands-on. All practice is done legally and ethically: in my own lab, in CTFs, and in authorized bug bounty programs only.

## Current status
- **Days completed:** 17
- **Latest:** Bash conditions, loops and arguments (if/else, for, $1). Next: more Bash scripting and Python basics.

## Skills snapshot (honest)
| Area | Level | Evidence |
|---|---|---|
| Networking | Beginner, basics complete | [Cheat sheet](notes/day-10.md), [mini project](projects/how-a-website-loads.md) |
| Linux / Kali | Beginner, basics + permissions, users, processes, find/grep, apt | [Day 11](notes/day-11.md), [Day 12](notes/day-12.md), [self-test 13.5/15](notes/day-13.md), [Day 14](notes/day-14.md), [Day 15](notes/day-15.md) |
| Web security | Not started | |
| Python / Bash | Not started | |

## Progress log

| Day | Topic | Notes |
|---|---|---|
| 1 | Computer and Internet basics | [day-01](notes/day-01.md) |
| 2 | IP addresses (public vs private) | [day-02](notes/day-02.md) |
| 3 | DNS | [day-03](notes/day-03.md) |
| 4 | Ports and protocols | [day-04](notes/day-04.md) |
| 5 | HTTP requests, responses and status codes | [day-05](notes/day-05.md) |
| 6 | TCP vs UDP | [day-06](notes/day-06.md) |
| 7 | LAN, WAN, router, switch, default gateway | [day-07](notes/day-07.md) |
| 8 | HTTPS, TLS and certificates | [day-08](notes/day-08.md) |
| 9 | Mini project: what happens when I type github.com | [project](projects/how-a-website-loads.md) |
| 10 | Networking wrap-up and cheat sheet | [day-10](notes/day-10.md) |
| 11 | Introduction to Linux (terminal basics) | [day-11](notes/day-11.md) |
| 12 | Linux file system (in Kali) | [day-12](notes/day-12.md) |
| 13 | Revision and self-exams (networking, Linux) | [day-13](notes/day-13.md) |
| 14 | Searching and text tools: find, grep, pipes | [day-14](notes/day-14.md) |
| 15 | Packages with apt | [day-15](notes/day-15.md) |
| 16 | Bash scripting basics: shebang, variables, read, quotes, chmod +x | [day-16](notes/day-16.md) |
| 17 | Bash conditions, loops and arguments: if/else, for, $1 | [day-17](notes/day-17.md) |
| 18 | Bash elif, while loops and argument checks | [day-18](notes/day-18.md) |
| 19 | Bash tasks in Python: input, if/elif, while, sys.argv, subprocess | [day-19](notes/day-19.md) |
| 20 | Python files and command output: open, with, file modes, subprocess | [day-20](notes/day-20.md) |
| 21 | Python: venv, requests, JSON, error handling (try/except) | [day-21](notes/day-21.md) |
## Featured project
**[What Happens When I Type github.com in My Browser?](projects/how-a-website-loads.md)**: a step-by-step walkthrough of DNS, routing, TCP, TLS and HTTP, verified with real commands on my own computer.

## My lab
I practice in a Kali Linux virtual machine. See [lab setup](labs/lab-setup.md) and [learning resources](resources.md).

## Tools and commands used so far
`ipconfig`, `ping`, `nslookup`, `netstat`, `tracert`, `curl`, Chrome DevTools (Network tab), Linux commands (`pwd`, `ls`, `cd`, `cat`, `mkdir`, `touch`, `rm`, `chmod`, `ip a`, `ps`, `jobs`, `kill`, `find`, `grep`, `wc`, `apt`, pipes)


## Roadmap

This is a plan, not a list of things I already know. Items are checked only when I have actually done them.

- [ ] **Phase 0: Foundation**
  - [x] Networking basics
  - [x] Linux basics (commands, permissions, users, processes, find/grep, pipes, apt)
  - [x] Bash scripting basics
  - [ ] Python for security (in progress: input, conditions, loops, arguments, files, command output; next: virtual environments, `requests`, JSON)
  - [ ] Git and GitHub (web editor basics done; secret hygiene and portfolio structure next)
- [ ] **Phase 1: Web and API security core:** HTTP in depth, Burp Suite, OWASP Top 10 (web), API security
- [ ] **Phase 2: AI security (started alongside Phase 1):** OWASP Top 10 for LLM applications, prompt injection and agent security in my own lab (Ollama)
- [ ] **Phase 3: Bug bounty:** recon, testing methodology, report writing, first authorized programs (web, API and AI)
- [ ] **Phase 4: Purple teaming:** logging, detection, MITRE ATT&CK and ATLAS, attack-and-defend exercises in my own lab
- [ ] **Phase 5: Professional level:** portfolio, advanced labs, write-ups, job preparation

All practice is done only in my own lab, on intentionally vulnerable practice sites, or in programs where I have written permission.

## Repository structure
```text
antor-cyb-sec/
├── README.md        You are here
├── notes/           Daily study notes (one file per day)
├── projects/        Mini projects and write-ups
├── labs/            Lab setup and lab notes
└── resources.md     Practice platforms and my progress
```

## Ethics
I only practice on systems I own or have explicit permission to test: my own lab, CTF platforms (such as PortSwigger Web Security Academy, TryHackMe, HackTheBox, OverTheWire) and officially authorized bug bounty programs. I never test real targets without permission.

For AI systems, I test only models I run myself (for example local models in Ollama) or AI features that are explicitly in scope of a bug bounty program. I do not try to make hosted AI services produce harmful content.

## Connect
- LinkedIn: [Abdur Rahaman Antor](https://www.linkedin.com/in/abdur-rahaman-antor)
