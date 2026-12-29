# Day 20: Python Files and Command Output

## What I learned
- `open()` with `with` reads a file line by line; `line.strip()` removes the trailing newline.
- File modes: `"r"` reads, `"w"` writes and erases the old content, `"a"` adds to the end.
- `subprocess.run([...], capture_output=True, text=True)` keeps a command's output inside Python.
- `python3` runs code files (`.py`). A data file such as `names.txt` must be read with `open()`, not run.
- A script opens files relative to the folder it is run from, so data files and scripts should live together.

## My results
- `readfile.py` printed the three names from `names.txt` with line numbers.
- `writefile.py` wrote a line with `"w"`, read it back, then added a second line with `"a"` and read again.
- `cmdout.py` printed the current user and date by capturing the output of `whoami` and `date`.
- `pingcheck.py 127.0.0.1` printed `up`; running it with no argument printed a usage message.

## Mistakes
- Ran `python3 names.txt` (`NameError`) and `python3 out.txt` (`SyntaxError`): Python tried to run text files as code.
- Ran `./pingcheck.sh` from the home folder, but the script lives in `~/bash-practice` (`No such file or directory`).
- Typo in a test line ("secound").
- All scripts were left in the home folder; they need to live in `~/python-practice`.

## Not finished
- `failcount.py` with a fake log file (dictionary counting).
- Running a script from the wrong folder on purpose to see `FileNotFoundError`.
- `pingcheck.sh` with the empty-argument check.

## Questions I still have
- How do I use `requests` and JSON in Python?
- What is a virtual environment?

## Quiz
Not taken yet.
