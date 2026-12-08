import 'package:material_ui/material_ui.dart';

// #region skill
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
// #endregion
