import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Badge colors from Figma ("Badge").
enum PmBadgeTone {
  brand(AppColors.primary600, null, AppColors.black), // "New"
  success(AppColors.success50, AppColors.success200, AppColors.success700), // "Offer"
  info(AppColors.blueLight50, AppColors.blueLight200, AppColors.blueLight700), // "Interview"
  error(AppColors.error50, AppColors.error200, AppColors.error700), // "Rejected"
  grey(AppColors.grey50, AppColors.grey200, AppColors.grey700); // "Interview Requested"

  const PmBadgeTone(this.background, this.border, this.text);

  final Color background;
  final Color? border;
  final Color text;
}

/// Small pill label (Figma: "Badge").
class PmBadge extends StatelessWidget {
  const PmBadge({super.key, required this.label, required this.tone});

  final String label;
  final PmBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final border = tone.border;
    return Container(
      // Figma 8/2 padding, 1px inside stroke → minus 1px when bordered.
      padding: border == null
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 2)
          : const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
      decoration: BoxDecoration(
        color: tone.background,
        border: border == null ? null : Border.all(color: border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label, style: AppTextStyles.bodySmallMedium.copyWith(color: tone.text)),
    );
  }
}
