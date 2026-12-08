import 'package:material_ui/material_ui.dart';

/// PROTOTYPE ONLY — design states the switcher can show.
/// Add a new value here when a new design state arrives from Figma.
enum UserState {
  candidateWithJob('Candidate · Has job'),
  applicantNoJob('Applicant · No job');

  const UserState(this.label);

  final String label;
}

/// Currently selected state. Screens listen to this.
final ValueNotifier<UserState> currentUserState = ValueNotifier(UserState.candidateWithJob);
