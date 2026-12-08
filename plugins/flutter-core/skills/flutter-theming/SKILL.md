---
name: flutter-theming
description: Keep Flutter colours and text styles in the theme. Use when styling a widget, adding dark mode, or when the user mentions themes, colours, ColorScheme, typography, design tokens or Material 3.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- Widgets read `Theme.of(context).colorScheme` and `textTheme`. No `Colors.*` or
  hex values outside the theme file.
- Start from `ColorScheme.fromSeed`, once per brightness.
- Brand values Material has no slot for go in a `ThemeExtension`.
- Component defaults live in `ThemeData` (`filledButtonTheme` and so on), not
  copied into each button.
- Never branch on `Brightness` in a widget. If you need to, a token is missing.
- Text on a colour uses its `on` pair: `primary` with `onPrimary`.

## Verify before finishing
- Grep the files you touched for `Colors.` and `Color(0x`.
- Test the screen in light and dark, and say what you looked at.

## Example
```dart
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({required this.success});
  final Color success;

  @override
  AppColors copyWith({Color? success}) =>
      AppColors(success: success ?? this.success);

  @override
  AppColors lerp(AppColors? other, double t) => other == null
      ? this
      : AppColors(success: Color.lerp(success, other.success, t)!);
}

ThemeData buildTheme(Brightness brightness) => ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF3B5BDB),
        brightness: brightness,
      ),
      extensions: [
        AppColors(
          success: brightness == Brightness.light
              ? const Color(0xFF2B8A3E)
              : const Color(0xFF8CE99A),
        ),
      ],
    );

class SavedLabel extends StatelessWidget {
  const SavedLabel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      'Saved',
      style: theme.textTheme.labelLarge
          ?.copyWith(color: theme.extension<AppColors>()!.success),
    );
  }
}
```
