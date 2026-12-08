---
name: feature-first-arch
description: Keep Flutter feature folders and layer imports clean. Use when adding a feature, moving files, creating a repository or use case, or when the user mentions architecture, layers, or folder structure.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- `presentation/` may import `domain/`. It may never import `data/`.
- `domain/` imports nothing from `data/` or `presentation/`, and nothing from
  your state library. Keep it plain Dart.
- No file in `core/` may import from `features/`.
- A new feature is a new folder, not another file in an existing one.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- A match is a bug to fix, not to explain.

## Example
```
lib/
  core/                     imports nothing from features/
  features/cart/
    domain/                 Item, abstract CartRepo. Plain Dart.
    data/                   ApiCartRepo implements CartRepo
    presentation/           CartScreen, sees CartRepo only
  main.dart                 the one place that joins ApiCartRepo to CartRepo
```
