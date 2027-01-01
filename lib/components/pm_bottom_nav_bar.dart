import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'pm_icon.dart';

/// Tabs of the employee bottom bar (Figma: "Employee Bottom Bar").
enum PmNavTab {
  home,
  jobs,
  timesheet,
  settings;

  /// Candidate (has job) bar — Figma "Employee Bottom Bar".
  static const candidateTabs = [home, jobs, timesheet, settings];

  /// Applicant (no job) bar — Figma "Applicant nav".
  static const applicantTabs = [home, jobs, settings];
}

class PmBottomNavBar extends StatelessWidget {
  const PmBottomNavBar({super.key, required this.tabs, required this.active, this.onTap});

  final List<PmNavTab> tabs;
  final PmNavTab active;
  final ValueChanged<PmNavTab>? onTap;

  /// Without the phone's own bottom inset.
  static const height = 64.0;

  static const _icons = {
    PmNavTab.home: PmIcons.menu,
    PmNavTab.jobs: PmIcons.briefcase,
    PmNavTab.timesheet: PmIcons.clock,
    PmNavTab.settings: PmIcons.setting2,
  };

  /// Active tab shows the bold icon (where Figma has one).
  static const _activeIcons = {
    PmNavTab.home: PmIcons.menuBold,
    PmNavTab.jobs: PmIcons.briefcaseBold,
  };

  static String iconFor(PmNavTab tab, bool active) =>
      (active ? _activeIcons[tab] : null) ?? _icons[tab]!;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: AppColors.white, boxShadow: AppShadows.bottomBar),
      child: SafeArea(
        top: false,
        child: Container(
          height: height,
          // Figma: 10px side inset, items spread evenly between.
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final tab in tabs)
                _NavItem(
                  icon: iconFor(tab, tab == active),
                  active: tab == active,
                  onTap: onTap == null ? null : () => onTap!(tab),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.active, this.onTap});

  final String icon;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: 64,
        height: 64,
        child: Stack(
          alignment: Alignment.center,
          children: [
            PmIcon(icon, size: 24),
            if (active)
              Positioned(
                top: 0,
                child: Container(
                  width: 15,
                  height: 2,
                  decoration: BoxDecoration(
                    color: AppColors.grey800,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
