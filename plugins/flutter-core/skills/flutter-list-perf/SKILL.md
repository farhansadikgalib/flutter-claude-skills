---
name: flutter-list-perf
description: Keep Flutter lists and scroll views fast. Use when the user mentions a long list, slow scrolling, stutter while scrolling, pagination, or asks about ListView, GridView or slivers.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- More than about ten children in a scroll view means `ListView.builder`, never
  a `Column` inside a `SingleChildScrollView`.
- Fixed-height rows: pass `itemExtent`. Uniform but unknown: `prototypeItem`.
  Either one lets Flutter skip layout for off-screen rows.
- Every item gets a stable `ValueKey` built from the model id, never the index.
- Mixed content means one `CustomScrollView` with slivers. Do not nest
  scrollables.
- Do not raise `scrollCacheExtent` (`cacheExtent` is deprecated) past two screens without a measurement to justify
  it.
- Pagination triggers on a scroll threshold, never inside `itemBuilder`.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- For a scroll complaint, ask for a profile-mode run. Debug-mode frame times
  prove nothing.

## Example
```dart
return CustomScrollView(
  slivers: [
    const SliverAppBar(title: Text('Products'), floating: true),
    SliverFixedExtentList.builder(
      itemExtent: 72, // layout for off-screen rows is skipped entirely
      itemCount: items.length,
      itemBuilder: (context, i) =>
          ProductRow(key: ValueKey(items[i].id), item: items[i]),
    ),
  ],
);
```
