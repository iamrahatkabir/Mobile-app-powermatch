import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pm_icon.dart';

/// Button looks from Figma ("Button", 48px pill). Tertiary: text only, no fill or border.
enum PmPillTone { primary, secondary, outline, tertiary }

/// Full-width 48px pill button built on ShadButton.
/// [onPressed] null → Figma "Disabled" state (grey100, grey400 text).
class PmPillButton extends StatelessWidget {
  const PmPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = PmPillTone.primary,
    this.trailingIcon,
    this.fullWidth = true,
    this.large = false,
    this.small = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final PmPillTone tone;
  final String? trailingIcon;

  /// false → hugs its label (16px side padding), like Figma "Go to PowerShop".
  final bool fullWidth;

  /// true → 56px tall with a 16px label (Figma "Button" large).
  final bool large;

  /// true → 36px tall with a 12px label, for a button inside a row.
  final bool small;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;
    final (Color bg, Color pressed, Color text) = disabled
        ? (AppColors.grey100, AppColors.grey100, AppColors.grey400)
        : switch (tone) {
            PmPillTone.primary => (AppColors.primary600, AppColors.primary700, AppColors.grey800),
            PmPillTone.secondary => (AppColors.grey100, AppColors.grey200, AppColors.grey800),
            PmPillTone.outline => (AppColors.white, AppColors.grey50, AppColors.grey600),
            PmPillTone.tertiary => (Colors.transparent, AppColors.grey100, AppColors.grey800),
          };
    final radius = BorderRadius.circular(56);
    final height = large ? 56.0 : (small ? 36.0 : 48.0);
    final labelText = Text(
      label,
      style:
          (large
                  ? AppTextStyles.bodyLargeMedium
                  : small
                  ? AppTextStyles.bodySmallMedium
                  : AppTextStyles.bodyMediumMedium)
              .copyWith(color: text),
    );
    if (disabled) {
      // Plain box: ShadButton fades disabled buttons, Figma shows solid grey.
      return Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: bg, borderRadius: radius),
        child: labelText,
      );
    }
    return ShadButton(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: height,
      backgroundColor: bg,
      hoverBackgroundColor: pressed,
      pressedBackgroundColor: pressed,
      decoration: ShadDecoration(
        border: tone == PmPillTone.outline
            ? ShadBorder.all(color: AppColors.grey200, radius: radius)
            : ShadBorder.all(radius: radius),
        disableSecondaryBorder: true,
      ),
      gap: 8,
      trailing: trailingIcon == null ? null : PmIcon(trailingIcon!, size: 20),
      onPressed: onPressed,
      child: labelText,
    );
  }
}
