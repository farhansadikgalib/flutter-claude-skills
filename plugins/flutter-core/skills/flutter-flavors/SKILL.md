---
name: flutter-flavors
description: Keep Flutter dev, staging and production builds separate. Use when adding an environment, or when the user mentions flavors, flavours, schemes, dart-define, build config, env files or API keys.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- Flavours carry what the OS sees: app id, name, icon, signing. `--dart-define`
  carries what Dart sees: URLs and switches.
- Each flavour has its own application id, so they install side by side.
- Android `productFlavors` and iOS schemes use the same names.
- Config comes from `--dart-define-from-file=env/<name>.json`, read in one class.
- `fromEnvironment` must be `const`. Without it, the value can silently be empty.
- Dart defines are not secret. Anyone can read them out of the binary, so a real
  secret stays on your server.

## Verify before finishing
- Run `flutter build apk --debug --flavor <name>
  --dart-define-from-file=env/<name>.json` for each flavour you changed.
- Confirm production config holds no staging URL.

## Example
```dart
// Read once, here. Nothing else in the app calls fromEnvironment.
abstract final class Env {
  static const apiUrl = String.fromEnvironment('API_URL');
  static const name = String.fromEnvironment('ENV', defaultValue: 'dev');

  static void check() {
    if (apiUrl.isEmpty) {
      throw StateError('Run with --dart-define-from-file=env/$name.json');
    }
  }
}
```
