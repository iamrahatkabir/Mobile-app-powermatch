import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../components/pm_icon.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../walkthrough/walkthrough.dart';
import 'design_categories.dart';
import 'design_landing.dart';
import 'prototype_states.dart';

/// PROTOTYPE ONLY — floating panel to switch design states.
/// Drag it by its title. "Hide" tucks it into a tab on the screen edge.
/// Sits over the whole window, so on desktop it can live outside the phone frame.
/// Developers: remove this wrapper in main.dart for the real app.
class StateSwitcher extends StatefulWidget {
  const StateSwitcher({super.key, required this.child});

  final Widget child;

  @override
  State<StateSwitcher> createState() => _StateSwitcherState();
}

class _StateSwitcherState extends State<StateSwitcher> {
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              // Back to the landing page (all designs).
              if (kIsWeb)
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: DesignLanding.show,
                    child: const Padding(
                      padding: EdgeInsets.fromLTRB(0, AppSpacing.sm, AppSpacing.sm, AppSpacing.sm),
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
                      child: Text('⠿  States', style: AppTextStyles.bodySmallSemiBold),
                    ),
                  ),
                ),
              ),
              ShadButton.ghost(
                size: ShadButtonSize.sm,
                onPressed: onHide,
                child: Text('Hide', style: AppTextStyles.bodySmallMedium),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // The approved guided tutorial (v5): default on launch.
                  _Section(
                    title: 'Final version',
                    child: ValueListenableBuilder<int?>(
                      valueListenable: Walkthrough.running,
                      builder: (context, running, _) => _SwitchButton(
                        label: tutorialLabel(5),
                        selected: running == 5,
                        onPressed: () => Walkthrough.arm(version: 5),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  // Earlier tutorial versions (v1–v4), kept for reference.
                  // One link for the whole guided tutorial (first login → all set).
                  // The running one is filled (v2: copy of v1 to design on).
                  _Section(
                    title: 'Walkthrough',
                    child: ValueListenableBuilder<int?>(
                      valueListenable: Walkthrough.running,
                      builder: (context, running, _) => Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _SwitchButton(
                            label: tutorialLabel(1),
                            selected: running == 1,
                            onPressed: Walkthrough.arm,
                          ),
                          _SwitchButton(
                            label: tutorialLabel(2),
                            selected: running == 2,
                            onPressed: () => Walkthrough.arm(version: 2),
                          ),
                          // v3: copy of v2 to design on.
                          _SwitchButton(
                            label: tutorialLabel(3),
                            selected: running == 3,
                            onPressed: () => Walkthrough.arm(version: 3),
                          ),
                          // v4: v3 plus a guide character.
                          _SwitchButton(
                            label: tutorialLabel(4),
                            selected: running == 4,
                            onPressed: () => Walkthrough.arm(version: 4),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _Section(
                    title: 'Screens',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final screen in ScreenJump.values)
                          _SwitchButton(label: screen.label, selected: false, onPressed: screen.go),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _StateGroup<UserState>(
                    title: 'Home user',
                    notifier: currentUserState,
                    values: UserState.values,
                    label: (s) => s.label,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _StateGroup<JobsState>(
                    title: 'Jobs',
                    notifier: currentJobsState,
                    values: JobsState.values,
                    label: (s) => s.label,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _StateGroup<OfferState>(
                    title: 'Offer details (step 1)',
                    notifier: currentOfferState,
                    values: OfferState.values,
                    label: (s) => s.label,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One group of state buttons; the selected one is filled.
class _StateGroup<T> extends StatelessWidget {
  const _StateGroup({
    required this.title,
    required this.notifier,
    required this.values,
    required this.label,
  });

  final String title;
  final ValueNotifier<T> notifier;
  final List<T> values;
  final String Function(T) label;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<T>(
      valueListenable: notifier,
      builder: (context, selected, _) => _Section(
        title: title,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final value in values)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: value == selected
                    ? ShadButton(
                        size: ShadButtonSize.sm,
                        onPressed: () {},
                        child: Text(label(value), style: AppTextStyles.bodySmallMedium),
                      )
                    : ShadButton.outline(
                        size: ShadButtonSize.sm,
                        onPressed: () => notifier.value = value,
                        child: Text(label(value), style: AppTextStyles.bodySmallMedium),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Switcher link: filled when [selected], outlined otherwise.
class _SwitchButton extends StatelessWidget {
  const _SwitchButton({required this.label, required this.selected, required this.onPressed});

  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final text = Text(label, style: AppTextStyles.bodySmallMedium);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: selected
          ? ShadButton(size: ShadButtonSize.sm, onPressed: onPressed, child: text)
          : ShadButton.outline(size: ShadButtonSize.sm, onPressed: onPressed, child: text),
    );
  }
}

/// Collapsible group in the switcher. Only Final version starts open; the open
/// state is kept while the panel is hidden and shown again.
class _Section extends StatefulWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  static final _open = <String>{'Final version'};

  @override
  State<_Section> createState() => _SectionState();
}

class _SectionState extends State<_Section> {
  bool get _open => _Section._open.contains(widget.title);

  void _toggle() => setState(() {
    if (!_Section._open.remove(widget.title)) _Section._open.add(widget.title);
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _toggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Expanded(child: _GroupLabel(widget.title)),
                  AnimatedRotation(
                    turns: _open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 150),
                    child: const PmIcon(PmIcons.arrowDownSmall, size: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_open) widget.child,
      ],
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500));
}

/// Small tab on the right edge shown while the switcher is hidden.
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
              'States',
              style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.white),
            ),
          ),
        ),
      ),
    );
  }
}
