---
name: flutter-list-perf
description: Keep Flutter lists and scroll views fast. Use when the user mentions a long list, slow scrolling, stutter while scrolling, pagination, or asks about ListView, GridView or slivers.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- More than about ten children in a scroll view means `ListView.builder`, never
  a `Column` inside a `SingleChildScrollView`.
- Fixed-height rows: pass `itemExtent`. Uniform but unknown: `prototypeItem`.
  Either one lets Flutter skip layout for off-screen rows.
- Every item gets a stable `ValueKey` built from the model id, never the index.
- Mixed content means one `CustomScrollView` with slivers. Do not nest
  scrollables.
- Do not raise `cacheExtent` past two screens without a measurement to justify
  it.
- Pagination triggers on a scroll threshold, never inside `itemBuilder`.

## Example
```dart
CustomScrollView(
  slivers: [
    const SliverAppBar(title: Text('Products'), floating: true),
    SliverFixedExtentList(
      itemExtent: 72, // layout for off-screen rows is skipped entirely
      delegate: SliverChildBuilderDelegate(
        (context, i) => ProductRow(key: ValueKey(items[i].id), item: items[i]),
        childCount: items.length,
      ),
    ),
  ],
)
```
