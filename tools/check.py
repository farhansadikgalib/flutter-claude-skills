#!/usr/bin/env python3
"""Lint every skill. `--sync` first copies shared code into place.

Standard library only. Needs `dart` on PATH to run the verify scripts.
"""
import json
import re
import shutil
import subprocess
import sys
import tempfile
import textwrap
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MARK = "// ---- shared runner:"
BLOCK = re.compile(r"```dart\n(.*?)```", re.S)
REGION = re.compile(r"^[ \t]*// #region skill\n(.*?)^[ \t]*// #endregion", re.S | re.M)
# No `paths`: it hides a skill until a matching file is read, so it misses new code.
KEYS = {"name", "description", "allowed-tools", "disable-model-invocation"}
errors = []


def example_file(name):
    stem = name.replace("-", "_")
    for p in (f"lib/{stem}.dart", f"test/{stem}_test.dart", f"pigeons/{stem}.dart"):
        if (ROOT / "examples" / p).exists():
            return ROOT / "examples" / p
    return None


def main(sync):
    runner = (ROOT / "tools/verify_runner.dart").read_text()
    skills = sorted((p for p in ROOT.glob("plugins/*/skills/*") if p.is_dir()), key=lambda p: p.name)
    readme = (ROOT / "README.md").read_text()
    market = json.loads((ROOT / ".claude-plugin/marketplace.json").read_text())
    listed = {p["source"] for p in market["plugins"]}
    folders = {f"./plugins/{p.name}" for p in (ROOT / "plugins").iterdir() if p.is_dir()}
    if listed != folders:
        errors.append(f"marketplace.json and plugins/ differ: {listed ^ folders}")

    for skill in skills:
        name = skill.name
        md = skill / "SKILL.md"
        text = md.read_text()
        err = lambda m: errors.append(f"{name}: {m}")

        front = re.match(r"---\n(.*?)\n---\n", text, re.S)
        if not front:
            err("no frontmatter")
            continue
        fields = dict(l.split(": ", 1) for l in front[1].splitlines() if ": " in l)
        if fields.get("name") != name:
            err("name does not match the folder")
        if fields.keys() - KEYS:
            err(f"unknown frontmatter: {fields.keys() - KEYS}")
        desc = fields.get("description", "")
        if not 40 <= len(desc) <= 1024 or ("Use when" not in desc and "disable-model-invocation" not in fields):
            err("description must be 40-1024 characters and say 'Use when'")
        if "\n## Verify before finishing" not in text:
            err("no '## Verify before finishing' section")
        if len(text.splitlines()) > 120:
            err("over 120 lines, move detail to reference.md")
        if f"`{name}`" not in readme:
            err("not listed in README.md")

        source = example_file(name)
        if source:
            region = REGION.search(source.read_text())
            want = textwrap.dedent(region[1])
            if sync:
                text = BLOCK.sub(lambda _: f"```dart\n{want}```", text, count=1)
                md.write_text(text)
            block = BLOCK.search(text)
            if not block or block[1] != want:
                err(f"dart block differs from {source.relative_to(ROOT)}, run --sync")
        elif BLOCK.search(text):
            err("dart block with no compiled source in examples/")

        script = skill / "scripts/verify.dart"
        if not script.exists():
            continue
        body = script.read_text()
        if sync:
            body = body[: body.index(MARK)] + runner
            script.write_text(body)
        if body[body.index(MARK):] != runner:
            err("verify.dart runner is stale, run --sync")
        if "scripts/verify.dart" not in text:
            err("SKILL.md never runs its verify.dart")

        # It must catch the planted bugs, and stay quiet on our own example.
        fixture = ROOT / "tests/fixtures" / name
        expected = int((fixture / "expected_hits").read_text())
        out = subprocess.run(["dart", str(script), str(fixture)], capture_output=True, text=True)
        hits = len(out.stdout.splitlines())
        if out.returncode != 1 or hits != expected:
            err(f"fixture: wanted {expected} hits, got {hits}\n{out.stdout}{out.stderr}")
        if source and source.parent.name == "lib":
            with tempfile.TemporaryDirectory() as tmp:
                (Path(tmp) / "lib").mkdir()
                shutil.copy(source, Path(tmp) / "lib")
                out = subprocess.run(["dart", str(script), tmp], capture_output=True, text=True)
                if out.returncode:
                    err(f"its own example fails verify\n{out.stdout}{out.stderr}")

    print("\n".join(errors) if errors else f"OK: {len(skills)} skills")
    return 1 if errors else 0


sys.exit(main("--sync" in sys.argv))
