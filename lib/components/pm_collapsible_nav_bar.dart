import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'pm_bottom_nav_bar.dart';
import 'pm_icon.dart';

/// The normal [PmBottomNavBar], collapsed to a round button at the bottom right with the
/// icon of the current page. Tap → opens into the bar. Use with `extendBody: true`.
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

  static const _buttonSize = 56.0;
  static const _duration = Duration(milliseconds: 280);

  @override
  Widget build(BuildContext context) {
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final barHeight = PmBottomNavBar.height + safeBottom;
    return SizedBox(
      height: _buttonSize + AppSpacing.md + safeBottom,
      child: LayoutBuilder(
        builder: (context, box) => Align(
          alignment: Alignment.bottomRight,
          child: AnimatedContainer(
            duration: _duration,
            curve: Curves.easeOutCubic,
            width: expanded ? box.maxWidth : _buttonSize,
            height: expanded ? barHeight : _buttonSize,
            margin: expanded
                ? EdgeInsets.zero
                : EdgeInsets.only(right: AppSpacing.md, bottom: AppSpacing.md + safeBottom),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(expanded ? 0 : _buttonSize / 2),
              boxShadow: expanded ? AppShadows.bottomBar : AppShadows.dropShadow24,
            ),
            child: Stack(
              children: [
                // The bar, uncovered from the right as the button opens.
                Positioned(
                  top: 0,
                  right: 0,
                  width: box.maxWidth,
                  height: barHeight,
                  child: _fade(
                    visible: expanded,
                    child: PmBottomNavBar(
                      tabs: tabs,
                      active: active,
                      onTap: (tab) => tab == active ? onExpandedChanged(false) : onTap(tab),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: _fade(visible: !expanded, child: _button()),
                ),
              ],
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
}
