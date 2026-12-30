import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../data/mock/jobs_mock.dart';
import '../screens/auth/login_screen.dart';
import '../screens/jobs/job_details_screen.dart';
import '../screens/offer/sign_contract_screen.dart';
import '../screens/offer/submit_info_screen.dart';
import '../screens/powershop/powershop_screen.dart';
import '../walkthrough/walkthrough.dart';
import 'prototype_states.dart';

/// PROTOTYPE ONLY — what the landing page lists: categories → designs → versions.
/// New design: add a [Design] to a category. New version: add a [DesignVersion] to it;
/// they are lettered in order (Version A, Version B, …).
class DesignCategory {
  const DesignCategory(this.title, this.designs);

  final String title;
  final List<Design> designs;
}

class Design {
  const Design(this.title, this.versions);

  /// A design with a single version (no switcher shown).
  Design.single(this.title, VoidCallback open) : versions = [DesignVersion('', open)];

  final String title;
  final List<DesignVersion> versions;

  void openVersion(int index) {
    currentDesign.value = (this, index);
    versions[index].open();
  }
}

class DesignVersion {
  const DesignVersion(this.description, this.open);

  /// What this version shows, e.g. "Applicant · No job".
  final String description;

  /// Opens it in the app.
  final VoidCallback open;
}

/// The open design and its version (index). Null on the landing page.
final currentDesign = ValueNotifier<(Design, int)?>(null);

/// Ends the tutorial and opens [route] on its own, with every screen's sample data reset.
void openRoute(
  String route, {
  Object? argument,
  UserState user = UserState.candidateWithJob,
  JobsState jobs = JobsState.matches,
  OfferState offer = OfferState.canAccept,
}) {
  Walkthrough.stop();
  JobsMock.interviewRequested.value = {};
  currentUserState.value = user;
  currentJobsState.value = jobs;
  currentOfferState.value = offer;
  appNavigatorKey.currentState?.pushNamedAndRemoveUntil(route, (_) => false, arguments: argument);
}

DesignVersion _version(String description, String route, [Object? argument]) =>
    DesignVersion(description, () => openRoute(route, argument: argument));

DesignVersion _tutorial(int version, String description) =>
    DesignVersion(description, () => Walkthrough.arm(version: version));

/// Tutorial v5.
final finalTutorial = Design('Applicant first login', [_tutorial(5, '')]);

/// Tutorials v1–v4 = versions A–D.
final earlierTutorials = Design('Applicant first login', [
  _tutorial(1, 'Dimmed screen'),
  _tutorial(2, 'Yellow tooltip'),
  _tutorial(3, 'Glass tooltip'),
  _tutorial(4, 'Guide Patrick'),
]);

final designCategories = [
  DesignCategory('Final version', [finalTutorial]),
  DesignCategory('Walkthrough', [earlierTutorials]),
  DesignCategory('Screens', [
    Design.single('Splash', () => openRoute(AppRoutes.splash)),
    Design('Login', [
      _version('Empty', AppRoutes.login),
      _version('Filled', AppRoutes.login, LoginScreen.prefilledArg),
    ]),
    Design.single('Tier benefits', () => openRoute(AppRoutes.tierBenefits)),
    Design.single('Notifications', () => openRoute(AppRoutes.notifications)),
    Design('Job details', [
      _version('Interview', AppRoutes.jobDetails),
      _version(
        'Request interview',
        AppRoutes.jobDetails,
        const JobDetailsArgs(JobDetailsVariant.requestInterview),
      ),
      _version('Offer', AppRoutes.jobDetails, const JobDetailsArgs(JobDetailsVariant.offer)),
      _version(
        'Offer accepted',
        AppRoutes.jobDetails,
        const JobDetailsArgs(JobDetailsVariant.offerAccepted, showToast: true),
      ),
      _version(
        'Reward earned',
        AppRoutes.jobDetails,
        const JobDetailsArgs(JobDetailsVariant.offerAccepted, showToast: true, showReward: true),
      ),
    ]),
    Design('Offer · Step 2 Submit info', [
      _version('Empty', AppRoutes.submitInfo),
      _version('Filled', AppRoutes.submitInfo, SubmitInfoScreen.prefilledArg),
    ]),
    Design('Offer · Step 3 Sign contract', [
      _version('Loading', AppRoutes.signContract, SignContractScreen.loadingArg),
      _version('Contract', AppRoutes.signContract),
    ]),
    Design.single('Offer · Step 4 Hired', () => openRoute(AppRoutes.hired)),
    Design('PowerShop', [
      _version('Gift cards', AppRoutes.powerShop),
      _version('Gift card details', AppRoutes.powerShop, PowerShopScreen.productArg),
      _version('Purchased', AppRoutes.powerShop, PowerShopScreen.purchasedArg),
    ]),
  ]),
  DesignCategory('Home user', [
    Design('Home', [
      for (final user in UserState.values)
        DesignVersion(user.label, () => openRoute(AppRoutes.home, user: user)),
    ]),
  ]),
  DesignCategory('Jobs', [
    Design('Jobs for You', [
      for (final jobs in JobsState.values)
        DesignVersion(jobs.label, () => openRoute(AppRoutes.jobs, jobs: jobs)),
    ]),
  ]),
  DesignCategory('Offer details', [
    Design('Offer · Step 1 View offer', [
      for (final offer in OfferState.values)
        DesignVersion(offer.label, () => openRoute(AppRoutes.offerDetails, offer: offer)),
    ]),
  ]),
];
