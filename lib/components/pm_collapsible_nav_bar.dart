import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'pm_bottom_nav_bar.dart';
import 'pm_icon.dart';

/// Navigation bar collapsed to a round button at the bottom right, with the icon of the
/// current page. Tap → opens to the left into a full bar. Use with `extendBody: true`.
class PmCollapsibleNavBar extends StatelessWidget {
  const PmCollapsibleNavBar({
    super.key,
    required this.tabs,
    required this.active,
    required this.expanded,
    required this.onExpandedChanged,
    required this.onTap,
  });

  final List<PmNavTab> tabs;
  final PmNavTab active;
  final bool expanded;
  final ValueChanged<bool> onExpandedChanged;

  /// Another tab was tapped. The current tab only collapses the bar.
  final ValueChanged<PmNavTab> onTap;

  static const _size = 56.0;
  static const _duration = Duration(milliseconds: 280);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
        child: SizedBox(
          height: _size,
          child: LayoutBuilder(
            builder: (context, box) => Align(
              alignment: Alignment.centerRight,
              child: AnimatedContainer(
                duration: _duration,
                curve: Curves.easeOutCubic,
                width: expanded ? box.maxWidth : _size,
                height: _size,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.grey200),
                  boxShadow: AppShadows.dropShadow24,
                ),
                child: Stack(
                  children: [
                    // Full bar, uncovered from the right as the button opens.
                    Positioned(
                      top: 0,
                      bottom: 0,
                      right: 0,
                      width: box.maxWidth - 2, // minus the border
                      child: _fade(visible: expanded, child: _tabs()),
                    ),
                    Positioned.fill(
                      child: _fade(visible: !expanded, child: _button()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fade({required bool visible, required Widget child}) => IgnorePointer(
    ignoring: !visible,
    child: ExcludeSemantics(
      excluding: !visible,
      child: AnimatedOpacity(opacity: visible ? 1 : 0, duration: _duration, child: child),
    ),
  );

  Widget _button() => Semantics(
    button: true,
    label: 'Open navigation',
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onExpandedChanged(true),
      child: Center(child: PmIcon(PmBottomNavBar.iconFor(active, true), size: 24)),
    ),
  );

  Widget _tabs() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final tab in tabs)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => tab == active ? onExpandedChanged(false) : onTap(tab),
            child: SizedBox(
              width: 64,
              height: _size,
              child: Center(child: PmIcon(PmBottomNavBar.iconFor(tab, tab == active), size: 24)),
            ),
          ),
      ],
    ),
  );
}
