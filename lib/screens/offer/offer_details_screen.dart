import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/offer_mock.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../walkthrough/walkthrough.dart';
import '../jobs/widgets/job_details_widgets.dart';
import 'widgets/offer_widgets.dart';

/// Step 1 of 4 — "Offer Details" (Figma 15725:65892).
/// State "Has a job" (Figma 15725:66012): no Accept button, contact-PowerMatch note instead.
class OfferDetailsScreen extends StatelessWidget {
  const OfferDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentOfferState,
      builder: (context, state, _) {
        final hasJob = state == OfferState.hasJob;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: Scaffold(
            backgroundColor: AppColors.white,
            extendBody: true,
            bottomNavigationBar: OfferBottomAction(
              child: hasJob
                  ? const OfferNote('Please contact PowerMatch to accept this offer.')
                  : WalkTarget(
                      step: WalkStep.acceptOffer,
                      child: PmPillButton(
                        label: 'Accept Offer',
                        trailingIcon: PmIcons.arrowRight20,
                        // Tutorial v5: no Submit Info page, straight to the contract
                        // (it shows its loading skeleton first).
                        onPressed: () => Navigator.of(context).pushNamed(
                          Walkthrough.isActive && Walkthrough.v5
                              ? AppRoutes.signContract
                              : AppRoutes.submitInfo,
                        ),
                      ),
                    ),
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const OfferTopBar(title: 'Offer Details'),
                const OfferStepper(label: 'View Offer', step: 1),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 96),
                    children: [
                      const OfferWelcome(
                        title: 'Job Offer Details',
                        subtitle: 'The company sent you an offer. Please review the offer and accept it. ',
                      ),
                      LinedRows(
                        lastLine: false,
                        children: [
                          const DetailInfoRow(info: OfferMock.company),
                          // Figma swaps the order of these two rows in the "has a job" state.
                          if (hasJob) ...const [
                            DetailInfoRow(info: OfferMock.start),
                            DetailInfoRow(info: OfferMock.rate),
                          ] else ...const [
                            DetailInfoRow(info: OfferMock.rate),
                            DetailInfoRow(info: OfferMock.start),
                          ],
                          const JobLocationRow(),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
