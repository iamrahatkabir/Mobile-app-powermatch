import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/confetti_burst.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// End of the guided tutorial. Placeholder — final content/design to come from the designer.
class AllSetScreen extends StatelessWidget {
  const AllSetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        // Sparkles fall once from the top when the tutorial is completed.
        body: Stack(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(
                        color: AppColors.success50,
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        width: 64,
                        height: 64,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColors.success400,
                          shape: BoxShape.circle,
                        ),
                        child: const PmIcon(PmIcons.check30, size: 30),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'You’re all set!',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingH4,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You finished the guided tutorial.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
                    ),
                    const Spacer(),
                    PmPillButton(
                      label: 'Continue',
                      // Back to the real app: Home as an applicant who finished the tutorial.
                      onPressed: () {
                        currentUserState.value = UserState.applicantAfterTutorial;
                        Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const Positioned.fill(
              child: IgnorePointer(
                // Start once the screen has slid in.
                child: ConfettiBurst(delay: Duration(milliseconds: 400)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
