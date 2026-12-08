---
name: flutter-platform-channels
description: Keep Flutter native calls type-safe. Use when calling Kotlin or Swift from Dart, or when the user mentions MethodChannel, platform channels, Pigeon, native code, MissingPluginException or a plugin.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- Look for a maintained plugin on pub.dev before writing native code.
- Use Pigeon, not a hand-written `MethodChannel`. A typo becomes a compile error.
- Never edit generated files. Edit the definition and regenerate.
- Wrap the generated API in a Dart class. Widgets never touch it.
- Handle `PlatformException`, and say what happens on unsupported platforms.
- Native work that may block is `@async` and leaves the main thread. The reply
  goes back exactly once, on every path.

## Verify before finishing
- Run `dart run pigeon --input <definition>` and commit its output.
- Build both platforms. A Dart test cannot see a missing native registration. If
  you could build only one, say so.

## Example
```dart
@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/battery.g.dart',
    kotlinOut: 'android/app/src/main/kotlin/com/example/app/Battery.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.example.app'),
    swiftOut: 'ios/Runner/Battery.g.swift',
  ),
)
@HostApi()
abstract class BatteryApi {
  @async
  int levelPercent();
}
```
