import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pm_icon.dart';

/// Dark pill toast with a tick + close. [detail] adds a small second line.
class PmToast extends StatelessWidget {
  const PmToast({super.key, required this.message, this.detail, required this.onClose});

  final String message;
  final String? detail;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final detail = this.detail;
    return Container(
      padding: detail == null
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: AppColors.grey800, borderRadius: BorderRadius.circular(200)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PmIcon(PmIcons.tickCircleWhite, size: 20),
          SizedBox(width: detail == null ? 4 : 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.white),
                ),
                if (detail != null)
                  Text(
                    detail,
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey300),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(onTap: onClose, child: const PmIcon(PmIcons.closeWhite, size: 20)),
        ],
      ),
    );
  }
}
