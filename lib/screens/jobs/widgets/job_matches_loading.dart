import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../components/pm_pill_button.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../../profile/widgets/profile_checklist_sheet.dart';

/// Jobs for You while no match is found yet (Figma 24872:34883). It can take days, or never
/// happen, so it promises no time.
class JobMatchesLoading extends StatelessWidget {
  const JobMatchesLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const _CenteredMessage(
      title: 'Your next job is on its way',
      text: 'We’re finding the right match for you. We will notify you when it’s ready.',
    );
  }
}

/// Jobs for You while the profile is not complete: no matches without it. Same design as
/// [JobMatchesLoading], plus a button that opens the profile checklist.
class JobMatchesIncompleteProfile extends StatelessWidget {
  const JobMatchesIncompleteProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return _CenteredMessage(
      title: 'Your profile isn’t complete',
      text: 'You won’t get any job matches until you complete your profile.',
      action: PmPillButton(
        label: 'Complete Profile',
        fullWidth: false,
        onPressed: () => ProfileChecklistSheet.show(context),
      ),
    );
  }
}

/// Green circles, title, text and an optional button, in the middle of the page.
class _CenteredMessage extends StatelessWidget {
  const _CenteredMessage({required this.title, required this.text, this.action});

  final String title;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            const _MatchingCircle(),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.headingH4Bold.copyWith(height: 1.2, color: AppColors.grey800),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: 277,
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey700),
              ),
            ),
            if (action != null) ...[const SizedBox(height: AppSpacing.lg), action!],
          ],
        ),
      ),
    );
  }
}

/// Briefcase in two green circles. Soft waves leave the big circle and fade out. Still when
/// the phone is set to reduce motion.
class _MatchingCircle extends StatefulWidget {
  const _MatchingCircle();

  @override
  State<_MatchingCircle> createState() => _MatchingCircleState();
}

class _MatchingCircleState extends State<_MatchingCircle> with SingleTickerProviderStateMixin {
  static const _size = 200.0;
  static const _waves = 2;

  /// How far a wave grows beyond the big circle; ends just above the title.
  static const _growth = 0.24;

  late final _anim = AnimationController(vsync: this, duration: const Duration(seconds: 3));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _anim.reset();
    } else if (!_anim.isAnimating) {
      _anim.repeat();
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bigCircle = SvgPicture.asset(
      'assets/images/jobs/matching_circle_big.svg',
      width: _size,
      height: _size,
    );
    return SizedBox(
      width: _size,
      height: _size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < _waves; i++)
            AnimatedBuilder(
              animation: _anim,
              child: bigCircle,
              builder: (_, child) {
                final t = (_anim.value + i / _waves) % 1;
                return Opacity(
                  opacity: 0.6 * (1 - t),
                  child: Transform.scale(
                    scale: 1 + _growth * Curves.easeOut.transform(t),
                    child: child,
                  ),
                );
              },
            ),
          bigCircle,
          SvgPicture.asset('assets/images/jobs/matching_circle_small.svg', width: 120, height: 120),
          Image.asset('assets/images/jobs/matching_briefcase.png', width: 64, height: 64),
        ],
      ),
    );
  }
}
