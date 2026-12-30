import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'app_colors.dart';

/// All design tokens live here + app_colors.dart / app_text_styles.dart.
/// Screens must not hard-code colors/sizes.
class AppTheme {
  /// shadcn colors mapped to PowerMatch tokens.
  static const _colors = ShadColorScheme(
    background: AppColors.white,
    foreground: AppColors.grey900,
    card: AppColors.white,
    cardForeground: AppColors.grey900,
    popover: AppColors.white,
    popoverForeground: AppColors.grey900,
    primary: AppColors.primary600,
    primaryForeground: AppColors.grey800,
    secondary: AppColors.white,
    secondaryForeground: AppColors.grey800,
    muted: AppColors.grey50,
    mutedForeground: AppColors.grey500,
    accent: AppColors.grey100,
    accentForeground: AppColors.grey900,
    destructive: AppColors.error500,
    destructiveForeground: AppColors.white,
    border: AppColors.grey200,
    input: AppColors.grey300,
    ring: AppColors.grey400,
    selection: AppColors.primary400,
  );

  static ShadThemeData light = ShadThemeData(
    brightness: Brightness.light,
    colorScheme: _colors,
    textTheme: ShadTextTheme(googleFontBuilder: GoogleFonts.inter),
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

/// Corner radius scale.
class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 200;
}
