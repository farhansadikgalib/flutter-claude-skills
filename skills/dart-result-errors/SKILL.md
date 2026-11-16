---
name: dart-result-errors
description: Keep Dart error handling explicit and exhaustive. Use when writing a repository, data source or use case, or when the user mentions error handling, exceptions, try/catch, Result types or failures.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- Repositories return a sealed `Result<T>` with an `Ok` and an `Err` variant.
  Exceptions do not cross a layer boundary.
- An empty `catch` block is never acceptable. Log it or rethrow it.
- Switch on results exhaustively. No `default:` clause, so the compiler catches
  the next variant you add.
- Error types carry a user-facing message. Widgets never format exceptions.
