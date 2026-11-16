---
name: flutter-image-perf
description: Keep Flutter image memory and decoding under control. Use when adding images, thumbnails, avatars or a photo grid, or when the user mentions memory usage, out of memory, slow images, or large assets.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart"]
---

## Rules
- Any image rendered smaller than its source gets `cacheWidth` and
  `cacheHeight`, sized from `MediaQuery.devicePixelRatioOf(context)`.
- Above-the-fold artwork gets `precacheImage` in `didChangeDependencies`.
- Placeholders occupy the final size. A spinner that collapses to nothing causes
  a layout shift.
- Long lists of remote images use a caching image widget, not raw
  `Image.network`.
- Ship WebP for photos and SVG for icons. Never a PNG screenshot as an asset.

## Example
```dart
final dpr = MediaQuery.devicePixelRatioOf(context);

Image.network(
  item.imageUrl,
  width: 120,
  height: 120,
  fit: BoxFit.cover,
  cacheWidth: (120 * dpr).round(),  // decode at 120pt, not at 2000px
  cacheHeight: (120 * dpr).round(),
  frameBuilder: (_, child, frame, __) =>
      frame == null ? const SizedBox(width: 120, height: 120) : child,
)
```
