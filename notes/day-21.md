# Day 21 — Python: Virtual Environments, Requests, JSON, Error Handling

## What I learned
- **venv (Virtual Environment):** A separate toolbox for each Python project so packages from one project don't conflict with another. Created with `python3 -m venv ~/venv-sec`, activated with `source ~/venv-sec/bin/activate`, and turned off with `deactivate`.
- **requests library:** Used to send HTTP requests from Python and get responses from websites/APIs.
  - `r.status_code` → `200` means success, `404` means not found.
  - `r.json()` → converts the server's JSON response into a Python dictionary, making it easy to work with.
- **try/except:** Used to handle errors gracefully instead of letting the program crash. Example: `except ValueError` catches invalid conversions, `except Exception as e` catches general errors.
- **timeout parameter:** `timeout=10` means the request will wait up to 10 seconds for a response; if no response comes, it raises an exception which can be caught with try/except.
- **File modes recap:**
  - `"r"` — read only, can't modify the file.
  - `"w"` — write mode, **dangerous** because it erases all previous content.
  - `"a"` — append mode, adds new content after existing content without deleting anything.

## What I built
1. **basics.py** — A `safe_int()` function using try/except to safely convert strings to integers, skipping invalid values like "abc".
2. **web.py** — Fetched JSON data from `jsonplaceholder.typicode.com/users/1`, parsed the response, and printed the user's name, email, content-type, and first 120 characters of raw JSON.
3. **repocheck.py** — A script that checks my GitHub repository's `notes/` and `labs/` folders using the GitHub API, confirming which daily notes exist and which are missing.
4. **req2.py** — Tested error handling with an invalid URL, confirmed `try/except` catches `InvalidURL` errors without crashing.

## Mistakes I made and fixed
- Typo'd the venv folder name (`venv-sce` instead of `venv-sec`) — fixed using `mv` to rename it.
- Got an `IndentationError` in `basics.py` because `numbers.append(n)` wasn't indented correctly inside the `if` block — fixed by correcting the indentation in nano.
- `repocheck.py` initially checked for `day16.md` (no hyphen) but my actual files are named `day-16.md` (with hyphen) — fixed the filename pattern in the script. Still found `day-16.md` itself missing from the repo (need to re-check and upload it).

## Quiz score: 3.5 / 4
- Q1 (venv): Mostly correct, minor misunderstanding about *why* venv prevents conflicts (it's about package version conflicts between projects, not system crashes).
- Q2 (status codes, JSON): Fully correct.
- Q3 (try/except, timeout): Mostly correct, small misunderstanding — `timeout=10` doesn't wait-then-retry, it raises an exception if no response comes within 10 seconds.
- Q4 (file modes review): Fully correct.

## Next
- Confirm `notes/day-16.md` exists in the repo (currently showing as missing).
- Move into M06: Web fundamentals (HTTP in depth, DevTools, Burp Suite basics).
