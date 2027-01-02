import 'package:material_ui/material_ui.dart';

/// PROTOTYPE ONLY — the "New user" flow is open: no guided tutorial, Sign In lands on
/// Jobs for You, with only jobs the user hasn't acted on yet. Null → not open.
NewUserVersion? newUserVersion;

enum NewUserVersion {
  /// A — plain job list; request from Job details.
  list,

  /// B — pushes the user to request: top 3 matches with Request Interview, calm chat
  /// as in D, at most 5 waiting requests. Request Interview on Job details shakes. The
  /// cards name every required skill.
  push,

  /// C — same as B, but the top 3 cards have View Details, and Jobs for You has no bottom
  /// bar until the user comes back from a Job details page. Calm chat as in D, with three
  /// matching jobs.
  barAfterDetails,

  /// D — same as B, with View Details on the top 3 cards, the bottom bar on Jobs for You
  /// collapsed to a round button at the right (tap to open it), "3 companies near you need
  /// your skills now" above the top 3, on Job details what happens next, pay per month and
  /// "No CV needed", and a calm chat with what happens next, "Explore more jobs" and a toast
  /// with the requests left.
  companiesNearby,

  /// "Loading screen" (no letter) — no job matches yet on Jobs for You.
  loadingScreen,

  /// "Incomplete profile" (no letter) — no job matches until the profile is complete.
  incompleteProfile,
}

bool get newUserFlow => newUserVersion != null;

/// Loading screen only: Jobs for You waits for the first match.
bool get newUserLoadingScreen => newUserVersion == NewUserVersion.loadingScreen;

/// Incomplete profile only: Jobs for You asks to complete the profile.
bool get newUserIncompleteProfile => newUserVersion == NewUserVersion.incompleteProfile;

/// Versions B to D. Also the calm chat: what happens next, "Explore more jobs" and the
/// requests left in a toast.
bool get newUserPush => newUserVersion == NewUserVersion.push || newUserViewDetails;

/// Version B only: all required skills by name on the job cards.
bool get newUserSkillsOnCards => newUserVersion == NewUserVersion.push;

/// Version B only: requested jobs keep their place on Jobs for You and their button says
/// "Requested"; no requests left card. Withdrawing is on Job details.
bool get newUserRequestedInPlace => newUserVersion == NewUserVersion.push;

/// Versions C and D: View Details on the top 3 cards; the request is on Job details.
bool get newUserViewDetails => newUserBarAfterDetails || newUserCollapsedBar;

/// Version C only.
bool get newUserBarAfterDetails => newUserVersion == NewUserVersion.barAfterDetails;

/// Version D only.
bool get newUserCollapsedBar => newUserCompaniesNearby;

/// Version D only.
bool get newUserCompaniesNearby => newUserVersion == NewUserVersion.companiesNearby;

/// Version D only: what happens next (Job details and chat), pay per month and "No CV
/// needed" on Job details.
bool get newUserNextSteps => newUserCompaniesNearby;

/// Version C only: three matching jobs in the chat, above "Explore more jobs".
bool get newUserJobsInChat => newUserBarAfterDetails;

/// Versions B and C: the steps (Request → Reply → Interview) above Request Interview, with
/// moving dots between Requested and Reply while the user waits.
bool get newUserStepsAboveButton => newUserRequestedInPlace || newUserBarAfterDetails;

/// Version C only: the same moving dots in the chat.
bool get newUserChatReplyAnimation => newUserBarAfterDetails;

/// "96% Skills Match" in versions B to D, "96% Match" everywhere else.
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
