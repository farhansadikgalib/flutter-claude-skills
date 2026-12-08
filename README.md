# Flutter Claude Skills

[![check](https://github.com/farhansadikgalib/flutter-claude-skills/actions/workflows/check.yml/badge.svg)](https://github.com/farhansadikgalib/flutter-claude-skills/actions/workflows/check.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Twenty-five skills that teach Claude Code how to write Flutter the way a careful senior
developer would: fast lists, narrow rebuilds, real loading and error states, accessible
controls, purposeful motion, and one state library used one way.

- **Checked, not just written.** Thirteen skills ship a script that lists every broken
  rule by file and line.
- **Examples that compile.** Every Dart snippet is built and tested against the latest
  stable Flutter each week.
- **Small.** Each skill is a short list of rules, loaded only when your request needs it.

A skill is a folder with a `SKILL.md` file in it. Claude keeps each skill's
`description` in context and opens the full file only when your request matches it.

## Install

As a plugin, inside Claude Code:

```
/plugin marketplace add farhansadikgalib/flutter-claude-skills
/plugin install flutter-core@flutter-claude-skills
```

Then add **one** state library, because the three contradict each other:
`flutter-riverpod`, `flutter-bloc` or `flutter-getx`.

Or copy them into your repo, so your whole team gets them. This reads your
`pubspec.yaml`, picks the right state library, and never overwrites a skill you already
have:

```bash
git clone https://github.com/farhansadikgalib/flutter-claude-skills.git /tmp/fcs
dart /tmp/fcs/install.dart path/to/your/app
```

Project skills live at `.claude/skills/<name>/SKILL.md`. Personal ones live at
`~/.claude/skills/` and follow you across every project. If both define the same name,
the personal one wins.

## The skills

### Performance

| Skill | What it enforces |
| --- | --- |
| `flutter-widget-perf` | `const` constructors, leaf-level listeners, `RepaintBoundary` |
| `flutter-list-perf` | Builders over literals, `itemExtent`, sane `scrollCacheExtent` |
| `flutter-image-perf` | `cacheWidth` or `cacheHeight`, precaching, no layout shift |

### UX

| Skill | What it enforces |
| --- | --- |
| `flutter-premium-ux` | Clear hierarchy, instant response, undo over confirmation |
| `flutter-motion-design` | Purposeful animation, one set of timings, reduced motion |
| `async-ui-states` | Loading, error, empty and data on every async surface |
| `flutter-a11y-audit` | Semantics labels, 48dp targets, text scaling, reduced motion |
| `go-router-nav` | Typed routes, deep links, no `BuildContext` across async gaps |

### Architecture

| Skill | What it enforces |
| --- | --- |
| `state-management-riverpod` | Generated providers, `AsyncValue`, `read` in callbacks |
| `state-management-bloc` | Sealed states, narrow builders, side effects in listeners |
| `state-management-getx` | Controllers from bindings, `Obx` on leaves |
| `feature-first-arch` | Feature folders and one-way layer imports, checked by script |
| `flutter-golden-tests` | Widget and golden tests written with the feature |
| `dart-result-errors` | Sealed `Result` types, exhaustive switches, no silent catch |

### Everyday work

| Skill | What it enforces |
| --- | --- |
| `flutter-networking` | Timeouts, safe retries, one place that knows about Dio |
| `flutter-firebase` | Rules with every query, bounded reads, typed documents |
| `flutter-l10n` | No hard-coded strings, ICU plurals, right-to-left layouts |
| `flutter-theming` | Colours and text styles from the theme, dark mode |
| `flutter-platform-channels` | Pigeon over hand-written channels |

### Shipping

| Skill | What it enforces |
| --- | --- |
| `flutter-flavors` | Separate dev, staging and production builds |
| `flutter-app-size` | Measure, change one thing, measure again |
| `flutter-release` | A store checklist. Runs only when you type its name |

### Migrations

| Skill | What it does |
| --- | --- |
| `migrate-riverpod-3` | Riverpod 2 to 3, including the silent behaviour changes |
| `migrate-getx-to-bloc` | GetX to Bloc, one feature at a time |
| `migrate-material-ui` | `flutter/material.dart` to the `material_ui` package |

## Checked, not just written

Thirteen skills carry a `verify.dart` that prints each broken rule with its line number, or
`CLEAN`. Put `// verify-ignore` on a line to allow it. They match text rather than parse
Dart, so expect the odd miss or false alarm. You can run one yourself:

```bash
dart .claude/skills/flutter-list-perf/scripts/verify.dart
```

Every Dart example is compiled from [examples/](examples/), and CI rechecks them weekly
against the latest stable Flutter.

## Writing your own

See [CONTRIBUTING.md](CONTRIBUTING.md) for the steps.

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

You can also force a skill regardless of matching by typing `/flutter-list-perf`
(`/flutter-core:flutter-list-perf` if you installed the plugin).

## CLAUDE.md vs skills

`CLAUDE.md` is always in context, so keep it short and put the things that are always
true there: your Flutter version, your package manager, which state library you use, how
to run the tests. Skills load on demand, so the long specific rules belong in them.

## Versions

Tested on Flutter 3.50 / Dart 3.14, with Riverpod 3, flutter_bloc 9, GetX 4 and
go_router 18. Examples import `material_ui`; on older Flutter, read that as
`package:flutter/material.dart`.

## Licence

MIT. Take them, edit them, make them yours — that's the point.
