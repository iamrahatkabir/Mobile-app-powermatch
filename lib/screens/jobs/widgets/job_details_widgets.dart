import 'package:material_ui/material_ui.dart';

import '../../../components/pm_badge.dart';
import '../../../components/pm_icon.dart';
import '../../../data/mock/job_details_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

/// Grey section title, e.g. "About The Job" (Figma: "Courses Header"), with 16px spacer above.
class DetailSectionHeader extends StatelessWidget {
  const DetailSectionHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16 + 8, 16, 8),
      child: Text(title, style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600)),
    );
  }
}

/// White rows separated by 1px grey lines.
class DetailRows extends StatelessWidget {
  const DetailRows({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const Divider(height: 1, thickness: 1, color: AppColors.grey200),
          child,
        ],
      ],
    );
  }
}

/// Orange icon tile (Figma: "Icon Container").
class OrangeIconTile extends StatelessWidget {
  const OrangeIconTile({
    super.key,
    required this.icon,
    this.size = 40,
    this.iconSize = 20,
    this.radius = 12,
  });

  final String icon;
  final double size;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.orange50,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: PmIcon(icon, size: iconSize),
    );
  }
}

/// Icon + label + value (or pills) row.
/// [footer] sits under the value (e.g. "Open in Maps"), [bottom] under the whole row (e.g. a map).
class DetailInfoRow extends StatelessWidget {
  const DetailInfoRow({
    super.key,
    required this.info,
    this.footer,
    this.bottom,
    this.background = AppColors.white,
  });

  final DetailInfo info;
  final Widget? footer;
  final Widget? bottom;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final pills = info.pills;
    final row = Row(
      crossAxisAlignment: info.alignTop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        OrangeIconTile(icon: info.icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Figma: label sits in a 20px-tall box.
              SizedBox(
                height: 20,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    info.label,
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                  ),
                ),
              ),
              if (pills != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [for (final p in pills) DetailPill(p)],
                  ),
                )
              else
                Text(info.value ?? '', style: AppTextStyles.bodyMediumMedium),
              ?footer,
            ],
          ),
        ),
      ],
    );
    return Container(
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: bottom == null
          ? row
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [row, const SizedBox(height: 12), bottom!],
            ),
    );
  }
}

/// Small grey chip (Figma: "Pill").
class DetailPill extends StatelessWidget {
  const DetailPill(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3), // 8/4 minus 1px stroke
      decoration: BoxDecoration(
        color: AppColors.grey25,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey700)),
    );
  }
}

/// Bulleted list (CSS list-disc with 21px indent).
class BulletList extends StatelessWidget {
  const BulletList({super.key, required this.items, this.gap = 0});

  final List<String> items;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, item) in items.indexed)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : gap),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 21,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 7),
                    child: Text('•', style: style),
                  ),
                ),
                Expanded(child: Text(item, style: style)),
              ],
            ),
          ),
      ],
    );
  }
}

/// Row with a title and an up/down arrow that toggles its content.
class CollapsibleBlock extends StatefulWidget {
  const CollapsibleBlock({
    super.key,
    required this.title,
    required this.child,
    this.titleColor = AppColors.grey800,
    this.trailingBadge,
    this.initiallyOpen = true,
    this.collapsedPreview,
  });

  final String title;
  final Widget child;
  final Color titleColor;
  final Widget? trailingBadge;
  final bool initiallyOpen;

  /// Shown under the title while closed (e.g. a shortened description).
  final Widget? collapsedPreview;

  @override
  State<CollapsibleBlock> createState() => _CollapsibleBlockState();
}

class _CollapsibleBlockState extends State<CollapsibleBlock> {
  late bool _open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _open = !_open),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyMediumMedium.copyWith(color: widget.titleColor),
                      ),
                    ),
                    if (widget.trailingBadge != null) widget.trailingBadge!,
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              PmIcon(_open ? PmIcons.arrowUpSmall : PmIcons.arrowDownSmall, size: 16),
            ],
          ),
        ),
        if (_open) ...[
          const SizedBox(height: AppSpacing.sm),
          widget.child,
        ] else if (widget.collapsedPreview != null) ...[
          const SizedBox(height: AppSpacing.sm),
          widget.collapsedPreview!,
        ],
      ],
    );
  }
}

/// Green "🔓 Must Have" badge.
class MustHaveBadge extends StatelessWidget {
  const MustHaveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(5, 1, 7, 1), // 6/2/8/2 minus 1px stroke
      decoration: BoxDecoration(
        color: PmBadgeTone.success.background,
        border: Border.all(color: PmBadgeTone.success.border!),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 12,
            height: 12,
            child: OverflowBox(
              maxWidth: 24,
              maxHeight: 24,
              child: Text('🔓', style: AppTextStyles.bodySmallRegular),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            'Must Have',
            style: AppTextStyles.textXsMedium.copyWith(color: PmBadgeTone.success.text),
          ),
        ],
      ),
    );
  }
}
