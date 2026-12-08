import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// PowerMatch type styles (Inter). Names match the Figma text styles.
class AppTextStyles {
  static TextStyle _inter(double size, FontWeight weight, double height) =>
      GoogleFonts.inter(fontSize: size, fontWeight: weight, height: height, color: AppColors.grey800);

  /// Body Small — 12
  static final bodySmallRegular = _inter(12, FontWeight.w400, 1.4);
  static final bodySmallMedium = _inter(12, FontWeight.w500, 1.4);
  static final bodySmallSemiBold = _inter(12, FontWeight.w600, 1.4);

  /// Body Medium — 14
  static final bodyMediumRegular = _inter(14, FontWeight.w400, 1.4);
  static final bodyMediumMedium = _inter(14, FontWeight.w500, 1.4);

  /// Body Large — 16
  static final bodyLargeMedium = _inter(16, FontWeight.w500, 1.5);
  static final bodyLargeSemiBold = _inter(16, FontWeight.w600, 1.5);

  /// Body XLarge — 18
  static final bodyXLargeBold = _inter(18, FontWeight.w700, 1.4);
}
