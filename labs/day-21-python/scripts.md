# Day 21 — Python Scripts

## basics.py
```python
def safe_int(text):
    try:
        return int(text)
    except ValueError:
        return None

values = ["10", "abc", "25"]
numbers = []

for v in values:
    n = safe_int(v)
    if n is not None:
        numbers.append(n)

print(numbers)
```

## web.py
```python
import requests

try:
    url = "".join(["https://", "jsonplaceholder.", "typicode.", "com/users/1"])
    r = requests.get(url, timeout=10)
    print("status code :", r.status_code)

    data = r.json()
    print("User Name:", data["name"])
    print("Email", data["email"])

except Exception as i:
    print("error", i)
```

## repocheck.py
```python
import requests

GITHUB_API = "https://api.github.com/repos/antor-cyber-sec/antor-cyb-sec/contents/"

def check_folder(folder_name, expected_files):
    url = GITHUB_API + folder_name
    response = requests.get(url, timeout=10)
    files = [item["name"] for item in response.json()]

    for expected in expected_files:
        if expected in files:
            print("ok     ", expected)
        else:
            print("MISSING", expected)

    print(f"{folder_name}_folder:", files)

check_folder("notes", ["day-16.md", "day-17.md", "day-19.md", "day-20.md"])
```

## req2.py
```python
import requests

try:
    r = requests.get("http://invalid-url-test", timeout=5)
    print(r.status_code)
except Exception as e:
    print("request failed", type(e).__name__)
```
