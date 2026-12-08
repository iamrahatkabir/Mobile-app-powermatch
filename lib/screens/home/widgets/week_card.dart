import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../components/cropped_image.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'section_title.dart';

/// Week summary: hours worked, earnings, "Submit Missing Hours" button.
class WeekCard extends StatelessWidget {
  const WeekCard({
    super.key,
    required this.week,
    required this.hours,
    required this.earnings,
    this.onSubmitMissingHours,
  });

  final int week;
  final String hours;
  final String earnings;
  final VoidCallback? onSubmitMissingHours;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey100),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: -1,
            right: -1,
            child: Opacity(
              opacity: 0.2,
              child: CroppedImage(
                asset: 'assets/images/home/day_card_illustration.png',
                width: 156,
                height: 102,
                left: -0.4699,
                top: -0.0023,
                scaleWidth: 1.9578,
                scaleHeight: 1.3286,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle('Week $week'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _Stat(value: hours, label: 'Worked this week'),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _Stat(
                        value: earnings,
                        label: 'Earnings',
                        alignEnd: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                SvgPicture.asset(
                  'assets/icons/line.svg',
                  width: double.infinity,
                  height: 1,
                  fit: BoxFit.fill,
                ),
                const SizedBox(height: AppSpacing.md),
                ShadButton(
                  width: double.infinity,
                  height: 48,
                  backgroundColor: AppColors.primary600,
                  hoverBackgroundColor: AppColors.primary700,
                  pressedBackgroundColor: AppColors.primary700,
                  decoration: ShadDecoration(
                    border: ShadBorder.all(radius: BorderRadius.circular(56)),
                  ),
                  onPressed: onSubmitMissingHours,
                  child: Text(
                    'Submit Missing Hours →',
                    style: AppTextStyles.bodyMediumMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.value,
    required this.label,
    this.alignEnd = false,
  });

  final String value;
  final String label;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final align = alignEnd ? TextAlign.right : TextAlign.left;
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(value, textAlign: align, style: AppTextStyles.bodyXLargeBold),
        Text(
          label,
          textAlign: align,
          style: AppTextStyles.bodySmallRegular.copyWith(
            color: AppColors.grey500,
          ),
        ),
      ],
    );
  }
}
