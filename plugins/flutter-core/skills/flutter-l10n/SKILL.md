---
name: flutter-l10n
description: Keep Flutter text translatable. Use when adding any user-facing string, or when the user mentions localisation, localization, l10n, i18n, translations, ARB files, plurals, RTL or date and currency formats.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- No user-facing string literals in widgets. Each one is a key in the ARB file.
- Keys name the meaning (`cartEmptyTitle`), not the text (`yourCartIsEmpty`).
- Never join translated fragments. Use placeholders; word order differs.
- Counts use ICU plurals, always with an `other` case.
- Dates, numbers and money go through `intl` with the active locale.
- Use `EdgeInsetsDirectional` and `AlignmentDirectional`, so right-to-left works.
- Import the generated class from your own `lib/`. The old `package:flutter_gen`
  import and `synthetic-package: true` have been removed from Flutter.

## Verify before finishing
- Run `flutter gen-l10n` and report untranslated messages per locale.
- Grep the files you touched for `Text('` and `EdgeInsets.only(left`.

## Example
```yaml
# l10n.yaml. pubspec.yaml also needs `generate: true` under `flutter:`
arb-dir: lib/l10n
template-arb-file: app_en.arb
nullable-getter: false
```

```json
{
  "cartCount": "{count, plural, =0{Your cart is empty} one{1 item} other{{count} items}}",
  "@cartCount": { "placeholders": { "count": { "type": "int" } } }
}
```
