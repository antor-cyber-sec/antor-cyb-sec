# Day 19: Python scripts (Bash tasks rewritten in Python)

All scripts were run on my own Kali VM.

## age.py
```python
age = int(input("Enter your current age: "))
if age >= 18:
    print("Adult")
else:
    print("child")
```

## score.py
```python
score = int(input("Enter your score: "))
if score >= 80:
    print("A+")
elif score >= 60:
    print("B")
else:
    print("C or F")
```

## countdown.py
```python
i = 5
while i >= 1:
    print(i)
    i -= 1
print("Go!")
```

## args.py
```python
import sys

if len(sys.argv) < 2:
    print("Enter with your nickname")
    sys.exit(1)
print("Hello", sys.argv[1])
print(sys.argv)
```

## filecheck.py
```python
import os
import sys

if len(sys.argv) < 2:
    print("Run with your file's name")
    sys.exit(1)

if os.path.isfile(sys.argv[1]):
    print("File exist")
else:
    print("file not found")
```

## pingcheck.py
```python
import subprocess
import sys

if len(sys.argv) < 2:
    print("usage: python3 pingcheck.py HOST")
    sys.exit(1)

host = sys.argv[1]
result = subprocess.run(
    ["ping", "-c", "1", host],
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
)
if result.returncode == 0:
    print("up")
else:
    print("down")
```

## t.py (input() returns text)
```python
x = input("enter the number:")
print(type(x))
print(x + x)
```

## inj.py (command injection demo, learning only)
Unsafe on purpose, run only on my own VM with harmless commands (`echo`, `date`).
```python
import subprocess

text = "hello;date"
subprocess.run(["echo", text])                  # safe: list form, text stays plain data
subprocess.run("echo " + text, shell=True)      # unsafe: ';' starts a second command
```
