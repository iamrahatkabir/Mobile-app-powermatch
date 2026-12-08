import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';

/// Small grey title with a right arrow (e.g. "Week 34 >").
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: AppTextStyles.bodySmallMedium.copyWith(
            color: AppColors.grey500,
          ),
        ),
        const PmIcon(PmIcons.arrowRight, size: 14),
      ],
    );
  }
}
