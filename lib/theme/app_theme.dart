import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// All design tokens live here. Screens must not hard-code colors/sizes.
/// Placeholder: shadcn Slate. Swap for PowerMatch brand colors later.
class AppTheme {
  static const _lightColors = ShadSlateColorScheme.light();
  static const _darkColors = ShadSlateColorScheme.dark();

  static ShadThemeData light = ShadThemeData(
    brightness: Brightness.light,
    colorScheme: _lightColors,
    textTheme: _textTheme(_lightColors),
  );

  static ShadThemeData dark = ShadThemeData(
    brightness: Brightness.dark,
    colorScheme: _darkColors,
    textTheme: _textTheme(_darkColors),
  );

  /// shadcn's `muted` style has no color by default → give it mutedForeground.
  static ShadTextTheme _textTheme(ShadColorScheme colors) => ShadTextTheme(
        muted: ShadTextDefaultTheme.muted(family: kDefaultFontFamily)
            .copyWith(color: colors.mutedForeground),
      );
}

/// Spacing scale (4pt grid).
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}
