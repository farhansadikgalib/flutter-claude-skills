---
name: flutter-app-size
description: Make a Flutter app smaller to download. Use when the user mentions app size, APK size, IPA size, bundle size, download size, or an app that is too big.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- Measure first, then change one thing, then measure again. Never report a saving
  you did not measure.
- Ship an app bundle, not a universal APK. A universal APK carries every CPU type.
- Look at assets first. They are usually bigger than the code: images to WebP,
  fonts cut down to the weights you use, video streamed.
- `assets/` entries in `pubspec.yaml` ship whole folders. Check for strays.
- Remove unused packages, above all those with native code.
- Release with `--obfuscate --split-debug-info=<dir>`, and keep that directory, or
  crash reports become unreadable.

## Verify before finishing
- Run `flutter build appbundle --analyze-size --target-platform android-arm64`
  before and after. Report both totals and the largest items.
