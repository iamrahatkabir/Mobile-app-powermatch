import '../walkthrough/walkthrough.dart';
import 'prototype_states.dart';

/// PROTOTYPE ONLY — what the landing page lists: categories, each with its designs.
class DesignCategory {
  const DesignCategory(this.title, this.designs);

  final String title;
  final List<DesignLink> designs;
}

class DesignLink {
  const DesignLink(this.label, this.open);

  final String label;

  /// Opens the design in the app.
  final void Function() open;
}

/// Name of a guided tutorial version (v1 has no number).
String tutorialLabel(int version) =>
    version == 1 ? 'Applicant first login' : 'Applicant first login · v$version';

DesignLink _tutorial(int version) =>
    DesignLink(tutorialLabel(version), () => Walkthrough.arm(version: version));

/// New screens and states added to the enums in prototype_states.dart show up by themselves.
final designCategories = [
  DesignCategory('Final version', [_tutorial(5)]),
  DesignCategory('Walkthrough', [for (var v = 1; v <= 4; v++) _tutorial(v)]),
  DesignCategory('Screens', [for (final s in ScreenJump.values) DesignLink(s.label, s.go)]),
  DesignCategory('Home user', [
    for (final s in UserState.values)
      DesignLink(s.label, () {
        currentUserState.value = s;
        ScreenJump.home.go();
      }),
  ]),
  DesignCategory('Jobs', [
    for (final s in JobsState.values)
      DesignLink(s.label, () {
        currentJobsState.value = s;
        ScreenJump.jobs.go();
      }),
  ]),
  DesignCategory('Offer details (step 1)', [
    for (final s in OfferState.values)
      DesignLink(s.label, () {
        currentOfferState.value = s;
        ScreenJump.offerDetails.go();
      }),
  ]),
];
