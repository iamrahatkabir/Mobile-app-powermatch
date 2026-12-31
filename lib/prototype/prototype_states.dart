import 'package:material_ui/material_ui.dart';

/// PROTOTYPE ONLY — the "New user" flow is open: no guided tutorial, Sign In lands on
/// Jobs for You, with only jobs the user hasn't acted on yet. Null → not open.
NewUserVersion? newUserVersion;

enum NewUserVersion {
  /// A — plain job list; request from Job details.
  list,

  /// B — pushes the user to request: top 3 matches with Request Interview, similar jobs
  /// in the chat, at most 5 waiting requests.
  push,

  /// C — same as B, but the top 3 cards have View Details, and Request Interview on Job
  /// details shakes to draw attention.
  pushDetails,

  /// D — same as C, but Jobs for You has no bottom bar until the user comes back from a
  /// Job details page.
  barAfterDetails,

  /// E — same as C, but on Jobs for You the bottom bar is collapsed to a round button at
  /// the right; tap to open it.
  collapsedBar,
}

bool get newUserFlow => newUserVersion != null;

/// Versions B, C, D and E.
bool get newUserPush => newUserVersion == NewUserVersion.push || newUserPushDetails;

/// Versions C, D and E.
bool get newUserPushDetails =>
    newUserVersion == NewUserVersion.pushDetails || newUserBarAfterDetails || newUserCollapsedBar;

/// Version D only.
bool get newUserBarAfterDetails => newUserVersion == NewUserVersion.barAfterDetails;

/// Version E only.
bool get newUserCollapsedBar => newUserVersion == NewUserVersion.collapsedBar;

/// "96% Skills Match" in versions B to E, "96% Match" everywhere else.
String matchLabel(int percent) => newUserPush ? '$percent% Skills Match' : '$percent% Match';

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
