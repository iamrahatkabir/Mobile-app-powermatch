import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// PowerMatch type styles (Inter). Names match the Figma text styles.
class AppTextStyles {
  static TextStyle _inter(double size, FontWeight weight, double height) => GoogleFonts.inter(
    fontSize: size,
    fontWeight: weight,
    height: height,
    color: AppColors.grey800,
  );

  /// Body Small — 12
  static final bodySmallRegular = _inter(12, FontWeight.w400, 1.4);
  static final bodySmallMedium = _inter(12, FontWeight.w500, 1.4);
  static final bodySmallSemiBold = _inter(12, FontWeight.w600, 1.4);

  /// Body Medium — 14
  static final bodyMediumRegular = _inter(14, FontWeight.w400, 1.4);
  static final bodyMediumMedium = _inter(14, FontWeight.w500, 1.4);
  static final bodyMediumSemiBold = _inter(14, FontWeight.w600, 1.4);

  /// Body Large — 16
  static final bodyLargeRegular = _inter(16, FontWeight.w400, 1.5);
  static final bodyLargeMedium = _inter(16, FontWeight.w500, 1.5);
  static final bodyLargeSemiBold = _inter(16, FontWeight.w600, 1.5);

  /// Heading H4 — 24
  static final headingH5 = _inter(20, FontWeight.w500, 1.5);
  static final textXsRegular = _inter(12, FontWeight.w400, 18 / 12); // Figma "Text xs/Regular"
  static final textSmRegular = _inter(14, FontWeight.w400, 20 / 14); // Figma "Text sm/Regular"
  static final textSmMedium = _inter(14, FontWeight.w500, 20 / 14); // Figma "Text sm/Medium"
  static final textXsMedium = _inter(12, FontWeight.w500, 18 / 12); // Figma "Text xs/Medium"
  static final textSmSemibold = _inter(14, FontWeight.w600, 20 / 14); // Figma "Text sm/Semibold"
  static final textMdSemibold = _inter(16, FontWeight.w600, 24 / 16); // Figma "Text md/Semibold"
  static final textXlMedium = _inter(20, FontWeight.w500, 30 / 20); // Figma "Text xl/Medium"

  /// Handwritten-style signature name on the contract (Figma: Times New Roman Italic 18).
  static const signature = TextStyle(
    fontFamily: 'Times New Roman',
    fontFamilyFallback: ['serif'],
    fontStyle: FontStyle.italic,
    fontSize: 18,
    height: 1.5,
    color: AppColors.grey800,
  );
  static final headingH4 = _inter(24, FontWeight.w500, 1.2).copyWith(color: AppColors.grey900);

  /// Small link (Figma: Body Small/SemiBold, Manrope) — e.g. "Forgot password?"
  static final linkSmall = GoogleFonts.manrope(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.7,
    letterSpacing: 0.3,
    color: AppColors.blueDark,
  );

  /// Body XLarge — 18
  static final bodyXLargeBold = _inter(18, FontWeight.w700, 1.4);
  static final bodyXLargeMedium = _inter(18, FontWeight.w500, 1.4); // Figma "Body XLarge/Medium"
  static final bodyXLargeSemiBold = _inter(18, FontWeight.w600, 1.4);
  static final headingH4Bold = _inter(24, FontWeight.w600, 1.5); // Figma "Heading/H4-Bold"
  static final headingH3 = _inter(32, FontWeight.w600, 1.4); // Figma "Heading/H3"
}
