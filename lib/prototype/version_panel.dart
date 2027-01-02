import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../components/pm_icon.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import 'design_categories.dart';
import 'design_landing.dart';

/// PROTOTYPE ONLY — floating panel with the open design's name, a back arrow to the
/// landing page and, when the design has several, its versions (Version A, B, …).
/// Drag it by its title. "Hide" tucks it into a tab on the screen edge.
/// Sits over the whole window, so on desktop it can live outside the phone frame.
/// Developers: remove this wrapper in main.dart for the real app.
class VersionPanel extends StatefulWidget {
  const VersionPanel({super.key, required this.child});

  final Widget child;

  @override
  State<VersionPanel> createState() => _VersionPanelState();
}

class _VersionPanelState extends State<VersionPanel> {
  static const _panelWidth = 200.0;
  static const _mobileBreakpoint = 600.0;

  Offset? _position;
  bool? _hidden;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final size = box.biggest;
        // Phones start hidden so the design isn't covered.
        final isPhone = size.width < _mobileBreakpoint;
        _hidden ??= isPhone;
        // Phones: start mid-height so the edge tab doesn't cover the header.
        _position ??= Offset(AppSpacing.lg, isPhone ? size.height * 0.4 : AppSpacing.lg);
        final pos = _clamp(_position!, size);

        return Stack(
          children: [
            widget.child,
            if (_hidden!)
              Positioned(
                right: 0,
                top: pos.dy,
                child: _EdgeTab(onTap: () => setState(() => _hidden = false)),
              )
            else
              Positioned(
                left: pos.dx,
                top: pos.dy,
                child: _Panel(
                  width: _panelWidth,
                  maxHeight: size.height - pos.dy - AppSpacing.md,
                  onDrag: (delta) => setState(() => _position = _clamp(pos + delta, size)),
                  onHide: () => setState(() => _hidden = true),
                ),
              ),
          ],
        );
      },
    );
  }

  Offset _clamp(Offset p, Size area) => Offset(
    p.dx.clamp(0, (area.width - _panelWidth).clamp(0, double.infinity)),
    // Keep at least ~320px of panel on screen; the list scrolls when taller.
    p.dy.clamp(0, (area.height - 320).clamp(0, double.infinity)),
  );
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.width,
    required this.maxHeight,
    required this.onDrag,
    required this.onHide,
  });

  final double width;
  final double maxHeight;
  final ValueChanged<Offset> onDrag;
  final VoidCallback onHide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      constraints: BoxConstraints(maxHeight: maxHeight),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: AppShadows.dropShadow24,
      ),
      child: ValueListenableBuilder<(Design, int)?>(
        valueListenable: currentDesign,
        builder: (context, current, _) {
          final (design, selected) = current ?? (finalTutorial, 0);
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(design.title),
              if (design.versions.length > 1)
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, version) in design.versions.indexed)
                          _VersionButton(
                            // A, B, C…
                            title: version.name ?? 'Version ${String.fromCharCode(65 + i)}',
                            description: version.description,
                            selected: i == selected,
                            onTap: () => design.openVersion(i),
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  /// ← (all designs), design name (drag handle), Hide.
  Widget _header(String title) {
    return Row(
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: DesignLanding.show,
            child: const Padding(
              padding: EdgeInsets.all(AppSpacing.sm),
              child: PmIcon(PmIcons.back, size: 16),
            ),
          ),
        ),
        Expanded(
          child: MouseRegion(
            cursor: SystemMouseCursors.move,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanUpdate: (d) => onDrag(d.delta),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Text(title, style: AppTextStyles.bodySmallSemiBold),
              ),
            ),
          ),
        ),
        ShadButton.ghost(
          size: ShadButtonSize.sm,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          onPressed: onHide,
          child: Text('Hide', style: AppTextStyles.bodySmallMedium),
        ),
      ],
    );
  }
}

/// "Version A" (or the version's own name) + what it shows; the open one is filled.
class _VersionButton extends StatelessWidget {
  const _VersionButton({
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Semantics(
        button: true,
        selected: selected,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: AppSpacing.sm),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary600 : AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(color: selected ? AppColors.primary600 : AppColors.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.bodySmallSemiBold),
                  if (description.isNotEmpty)
                    Text(
                      description,
                      style: AppTextStyles.bodySmallRegular.copyWith(
                        color: selected ? AppColors.grey700 : AppColors.grey500,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small tab on the right edge shown while the panel is hidden.
class _EdgeTab extends StatelessWidget {
  const _EdgeTab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md, horizontal: 6),
          decoration: const BoxDecoration(
            color: AppColors.grey800,
            borderRadius: BorderRadius.horizontal(left: Radius.circular(AppRadius.md)),
          ),
          child: RotatedBox(
            quarterTurns: 3,
            child: Text(
              'Designs',
              style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.white),
            ),
          ),
        ),
      ),
    );
  }
}
