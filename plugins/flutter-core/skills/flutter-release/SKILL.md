---
name: flutter-release
description: Prepare a Flutter app for the App Store and Play Store.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
disable-model-invocation: true
---

## Steps
1. Stop if `git status` is not clean or `flutter analyze` or `flutter test` fails.
2. Raise `version:` in `pubspec.yaml`. The number after `+` must go up on every
   upload, even when the visible version does not.
3. Check the release config: production URLs, no debug flags, `INTERNET`
   permission in the main Android manifest (debug adds it for you).
4. Check signing. Keystores, `key.properties` and `.p8` files are never committed.
   Confirm with `git ls-files`.
5. Look up the current store rules for target SDK, Xcode version and privacy
   declarations. They change yearly, so do not go from memory.
6. Build: `flutter build appbundle` and `flutter build ipa`, both with
   `--obfuscate --split-debug-info=build/symbols`. Keep the symbols.
7. Write release notes from the commits since the last tag, for users.
8. Stop. Uploading, tagging and submitting are the user's call. Ask first.

## Verify before finishing
- Install the release build on a real device and open it. Shrinking breaks things
  that debug builds never show. If you cannot, say it was not done.
- Report the version, build number, artefact paths and where the symbols are.
