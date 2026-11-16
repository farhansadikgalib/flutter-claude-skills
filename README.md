# Flutter Claude Skills

Twelve small `SKILL.md` files that teach Claude your Flutter conventions, so you stop
correcting the same things in every session.

A skill is a folder with a `SKILL.md` file in it: a little YAML, then Markdown. Claude
keeps every skill's `description` in context at all times and opens the full file only
when your request matches it. Commit them to your repo and everyone who clones it
inherits the same conventions.

## Install

Copy the skills you want into your Flutter project:

```bash
git clone https://github.com/farhansadikgalib/flutter-claude-skills.git /tmp/fcs
mkdir -p .claude/skills
cp -r /tmp/fcs/skills/flutter-widget-perf .claude/skills/
cp -r /tmp/fcs/skills/async-ui-states    .claude/skills/
# ...and so on, or copy them all:
# cp -r /tmp/fcs/skills/* .claude/skills/
```

Project skills live at `.claude/skills/<name>/SKILL.md` and travel with the repo.
Personal ones live at `~/.claude/skills/` and follow you across every project. If both
define the same name, the personal one wins.

You don't need all of them. Two or three already change how the generated code reads.

## Pick one state-management skill

Three of these cover the same ground for different libraries. **Install exactly one**,
or they will contradict each other:

| If your app uses | Install |
| --- | --- |
| Riverpod | `state-management-riverpod` |
| Bloc / Cubit | `state-management-bloc` |
| GetX | `state-management-getx` |

## The skills

### Performance

| Skill | What it enforces |
| --- | --- |
| `flutter-widget-perf` | `const` constructors, leaf-level listeners, `RepaintBoundary` |
| `flutter-list-perf` | Builders over literals, `itemExtent`, sane `cacheExtent` |
| `flutter-image-perf` | `cacheWidth`/`cacheHeight`, precaching, no layout shift |

### UX

| Skill | What it enforces |
| --- | --- |
| `async-ui-states` | Loading, error, empty and data on every async surface |
| `flutter-a11y-audit` | Semantics labels, 48dp targets, text scaling, reduced motion |
| `go-router-nav` | Typed routes, deep links, no `BuildContext` across async gaps |

### Architecture

| Skill | What it enforces |
| --- | --- |
| `state-management-*` | One library, used one way |
| `feature-first-arch` | Feature folders and one-way layer imports, checked by grep |
| `flutter-golden-tests` | Widget and golden tests written with the feature |
| `dart-result-errors` | Sealed `Result` types, exhaustive switches, no silent catch |

## Writing your own

Three things make the difference between a skill that fires and one that sits there:

1. **The `description` is the trigger.** It's the only part Claude reads before deciding
   whether to open the file. Write it as the symptom someone would actually type —
   "jank", "stutters", "rebuilds too often" — not as a summary of the contents. If a
   skill stops firing, the description is wrong, not the body.
2. **Rules, not essays.** Short imperative lines Claude can check beat three paragraphs
   of reasoning. Long reference tables belong in a `reference.md` next to `SKILL.md`,
   which Claude loads only when it needs it.
3. **Keep the verify section.** A skill that ends with "run `flutter analyze` and report
   what you see" catches far more than one that only gives advice. It turns a style
   guide into something closer to a test.

You can also force a skill regardless of matching by typing `/flutter-list-perf`.

## CLAUDE.md vs skills

`CLAUDE.md` is always in context, so keep it short and put the things that are always
true there: your Flutter version, your package manager, which state library you use, how
to run the tests. Skills load on demand, so the long specific rules belong in them.

## Versions

Written against Flutter 3.50 / Dart 3.13, with Riverpod 3, flutter_bloc 9 and GetX 4.
The rules are mostly version-independent; the example snippets are not.

## Licence

MIT. Take them, edit them, make them yours — that's the point.
