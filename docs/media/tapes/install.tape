Source docs/media/tapes/settings.tape

Output docs/media/install.gif

# The key is read from a local file inside Hide and is never shown or written here.
Hide
Type `cd "$(mktemp -d)" && python3.12 -m venv .venv && source .venv/bin/activate`
Enter
Type `export PS1='$ '`
Enter
Type `export XAI_API_KEY="$(grep -E '^XAI_API_KEY=' /Users/admin/Azus/companion_api/core/.env | cut -d= -f2- | tr -d "\"' ")"`
Enter
Type `clear`
Enter
Show

Type "# Install from PyPI"
Enter
Type "pip install -q ghost-word-probe"
Enter
Sleep 500ms
Hide
Wait+Line@120s /\$ ?$/
Show
Sleep 500ms
Type "# Run it with an AI you already use"
Enter
Type "cat > demo.py <<'EOF'"
Enter
Set TypingSpeed 8ms
Type `import json, os, re, urllib.request`
Enter
Type `import ghost_probe`
Enter
Enter
Type `def my_ai(text):`
Enter
Type `    body = {"model": "grok-4-1-fast-non-reasoning",`
Enter
Type `            "messages": [{"role": "user", "content": text}]}`
Enter
Type `    req = urllib.request.Request("https://api.x.ai/v1/chat/completions",`
Enter
Type `        data=json.dumps(body).encode(), headers={"Content-Type": "application/json",`
Enter
Type `        "Authorization": "Bearer " + os.environ["XAI_API_KEY"], "User-Agent": "demo"})`
Enter
Type `    return json.load(urllib.request.urlopen(req))["choices"][0]["message"]["content"]`
Enter
Enter
Type `report = ghost_probe.run(subject="a thermostat",`
Enter
Type `    boundary="home heating, not feelings about comfort", ask=my_ai)`
Enter
Type `credit = [l.strip() for l in report.splitlines()[-4:]]`
Enter
Type `lines = [l.replace("**", "").strip() for l in report.splitlines()]`
Enter
Type `body = [l for l in lines if l and l not in credit and l.strip("-─# ")]`
Enter
Type `verdict = re.search(r"^\W*(GHOST|REAL|SPLIT)\b", report, re.M).group(1)`
Enter
Type `print("Verdict: " + verdict, "", body[-1], "", *credit, sep="\n")`
Enter
Type "EOF"
Enter
Set TypingSpeed 35ms
Sleep 1s
Type "python demo.py"
Enter
Sleep 500ms
Hide
Wait+Screen@120s /Edition used/
Show
Sleep 6s
