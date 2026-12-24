import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../screens/auth/login_screen.dart';
import '../screens/jobs/job_details_screen.dart';
import '../screens/offer/sign_contract_screen.dart';
import '../screens/offer/submit_info_screen.dart';
import '../screens/powershop/powershop_screen.dart';
import '../walkthrough/walkthrough.dart';

/// PROTOTYPE ONLY — design states the switcher can show.
/// Add a new value here when a new design state arrives from Figma.
enum UserState {
  candidateWithJob('Candidate · Has job'),
  applicantNoJob('Applicant · No job'),
  applicantAfterTutorial('Applicant · Tutorial done');

  const UserState(this.label);

  final String label;
}

/// Currently selected state. Screens listen to this.
final ValueNotifier<UserState> currentUserState = ValueNotifier(UserState.candidateWithJob);

/// PROTOTYPE ONLY — Jobs screen states (Figma 11278:18289).
enum JobsState {
  profileIncomplete('Profile incomplete'),
  noMatches('No matches'),
  matches('Matches');

  const JobsState(this.label);

  final String label;
}

/// Currently selected Jobs state. The Jobs screen listens to this.
final ValueNotifier<JobsState> currentJobsState = ValueNotifier(JobsState.matches);

/// PROTOTYPE ONLY — "Offer Details" (step 1) states (Figma 15725:65892 / 15725:66012).
enum OfferState {
  canAccept('Can accept'),
  hasJob('Already has a job');

  const OfferState(this.label);

  final String label;
}

/// Currently selected Offer Details state.
final ValueNotifier<OfferState> currentOfferState = ValueNotifier(OfferState.canAccept);

/// PROTOTYPE ONLY — screens the switcher can jump to.
enum ScreenJump {
  splash('Splash', AppRoutes.splash),
  loginEmpty('Login · Empty', AppRoutes.login),
  loginFilled('Login · Filled', AppRoutes.login, LoginScreen.prefilledArg),
  home('Home', AppRoutes.home),
  tierBenefits('Tier benefits', AppRoutes.tierBenefits),
  jobs('Jobs', AppRoutes.jobs),
  jobDetailsInterview('Job details · Interview', AppRoutes.jobDetails),
  jobDetailsRequestInterview(
    'Job details · Req. interview',
    AppRoutes.jobDetails,
    JobDetailsArgs(JobDetailsVariant.requestInterview),
  ),
  notifications('Notifications', AppRoutes.notifications),
  jobDetailsOffer(
    'Job details · Offer',
    AppRoutes.jobDetails,
    JobDetailsArgs(JobDetailsVariant.offer),
  ),
  offerDetails('Offer · Step 1 View offer', AppRoutes.offerDetails),
  submitInfo('Offer · Step 2 Submit info', AppRoutes.submitInfo),
  submitInfoFilled('Offer · Step 2 Filled', AppRoutes.submitInfo, SubmitInfoScreen.prefilledArg),
  signContractLoading(
    'Offer · Step 3 Loading',
    AppRoutes.signContract,
    SignContractScreen.loadingArg,
  ),
  signContract('Offer · Step 3 Contract', AppRoutes.signContract),
  hired('Offer · Step 4 Hired', AppRoutes.hired),
  jobDetailsOfferAccepted(
    'Job details · Accepted',
    AppRoutes.jobDetails,
    JobDetailsArgs(JobDetailsVariant.offerAccepted, showToast: true),
  ),
  jobDetailsReward(
    'Job details · Reward',
    AppRoutes.jobDetails,
    JobDetailsArgs(JobDetailsVariant.offerAccepted, showToast: true, showReward: true),
  ),
  powerShop('PowerShop', AppRoutes.powerShop),
  powerShopProduct('PowerShop · Gift card', AppRoutes.powerShop, PowerShopScreen.productArg),
  powerShopPurchased('PowerShop · Purchased', AppRoutes.powerShop, PowerShopScreen.purchasedArg);

  const ScreenJump(this.label, this.route, [this.argument]);

  final String label;
  final String route;
  final Object? argument;

  void go() {
    Walkthrough.stop();
    appNavigatorKey.currentState?.pushNamedAndRemoveUntil(route, (_) => false, arguments: argument);
  }
}
