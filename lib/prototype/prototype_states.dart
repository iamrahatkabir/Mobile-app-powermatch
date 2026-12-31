import 'package:material_ui/material_ui.dart';

/// PROTOTYPE ONLY — the "New user" flow is open: no guided tutorial, Sign In lands on
/// Jobs for You, with only jobs the user hasn't acted on yet. Null → not open.
NewUserVersion? newUserVersion;

enum NewUserVersion {
  /// A — plain job list; request from Job details.
  list,

  /// B — pushes the user to request: best match with reasons, request on every card,
  /// similar jobs in the chat, "1 of 3" progress.
  push,
}

bool get newUserFlow => newUserVersion != null;
bool get newUserPush => newUserVersion == NewUserVersion.push;

/// PROTOTYPE ONLY — which design of a screen is showing. Each value is a version in
/// design_categories.dart (Version A, B, …, in this order).
/// Home (add a value when a new Home design arrives from Figma).
enum UserState {
  candidateWithJob('Candidate · Has job'),
  applicantNoJob('Applicant · No job'),
  applicantAfterTutorial('Applicant · Tutorial done');

  const UserState(this.label);

  final String label;
}

/// Currently selected Home design. The Home screen listens to this.
final ValueNotifier<UserState> currentUserState = ValueNotifier(UserState.candidateWithJob);

/// PROTOTYPE ONLY — Jobs screen designs (Figma 11278:18289).
enum JobsState {
  profileIncomplete('Profile incomplete'),
  noMatches('No matches'),
  matches('Matches');

  const JobsState(this.label);

  final String label;
}

/// Currently selected Jobs design. The Jobs screen listens to this.
final ValueNotifier<JobsState> currentJobsState = ValueNotifier(JobsState.matches);

/// PROTOTYPE ONLY — "Offer Details" (step 1) designs (Figma 15725:65892 / 15725:66012).
enum OfferState {
  canAccept('Can accept'),
  hasJob('Already has a job');

  const OfferState(this.label);

  final String label;
}

/// Currently selected Offer Details design.
final ValueNotifier<OfferState> currentOfferState = ValueNotifier(OfferState.canAccept);
