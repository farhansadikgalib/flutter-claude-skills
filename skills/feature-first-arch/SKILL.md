---
name: feature-first-arch
description: Keep Flutter feature folders and layer imports clean. Use when adding a feature, moving files, creating a repository or use case, or when the user mentions architecture, layers, or folder structure.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- `presentation/` may import `domain/`. It may never import `data/`.
- `domain/` imports nothing from `data/` or `presentation/`, and nothing from
  your state library. Keep it plain Dart.
- No file in `core/` may import from `features/`.
- A new feature is a new folder, not another file in an existing one.

## Verify before finishing
Run this and report the output. A match is a bug to fix, not to explain:

    grep -rn "features/[a-z_]*/data/" lib/features/*/presentation/ || echo CLEAN
