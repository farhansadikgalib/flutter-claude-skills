---
name: flutter-image-perf
description: Keep Flutter image memory and decoding under control. Use when adding images, thumbnails, avatars or a photo grid, or when the user mentions memory usage, out of memory, slow images, or large assets.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Rules
- Any image rendered smaller than its source gets `cacheWidth` or
  `cacheHeight`, never both: both together ignore the aspect ratio. Size it from `MediaQuery.devicePixelRatioOf(context)`.
- Above-the-fold artwork gets `precacheImage` in `didChangeDependencies`.
- Placeholders occupy the final size. A spinner that collapses to nothing causes
  a layout shift.
- Long lists of remote images use a caching image widget, not raw
  `Image.network`.
- Ship WebP for photos and SVG for icons. Never a PNG screenshot as an asset.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Say which images are now decoded smaller, and from what size to what size.

## Example
```dart
final dpr = MediaQuery.devicePixelRatioOf(context);

return Image.network(
  item.imageUrl,
  width: 120,
  height: 120,
  fit: BoxFit.cover,
  // Decode at 120pt, not at 2000px. One dimension only: setting both
  // squashes any source that is not square.
  cacheWidth: (120 * dpr).round(),
  frameBuilder: (_, child, frame, _) =>
      frame == null ? const SizedBox.square(dimension: 120) : child,
  errorBuilder: (_, _, _) => const SizedBox.square(
    dimension: 120,
    child: Icon(Icons.broken_image),
  ),
);
```
