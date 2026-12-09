import '../../components/pm_icon.dart';
import 'job_details_mock.dart';

/// Mock values for the job offer & contract flow (Figma section 15725:68362).
class OfferMock {
  static const companyName = 'Reno Power APS';
  static const hourlyRate = '290 DKK';
  static const startingDate = '22 May 2025 at 10:00 AM';
  static const jobLocation = '4517 Purdy Crescent, Arthur, Denmark';
  static const commuteTime = '13 min by car';

  /// Bottom note on the job details "Offer" screen.
  static const offerNoteDate = '24 May 2024, 15:00 - 16:00';

  // Step 1 rows.
  static const company = DetailInfo(
    icon: PmIcons.buildings,
    label: 'Company Name',
    value: companyName,
  );
  static const rate = DetailInfo(icon: PmIcons.moneyTime, label: 'Hourly Rate', value: hourlyRate);
  static const start = DetailInfo(
    icon: PmIcons.calendar2,
    label: 'Starting Date ',
    value: startingDate,
  );
  static const location = DetailInfo(
    icon: PmIcons.location,
    label: 'Job Location',
    value: jobLocation,
  );

  // Step 2 — "Update Your Information" (Filled values).
  static const submitFields = [
    SubmitField(label: 'CPR', placeholder: 'Enter your CPR number', filledValue: '1696086371'),
    SubmitField(label: 'Reg', placeholder: 'Enter your reg number', filledValue: '8524'),
    SubmitField(label: 'Conto', placeholder: 'Enter your conto number', filledValue: '9506932861'),
    SubmitField(
      label: 'Address',
      placeholder: 'Enter your address',
      filledValue: 'Copenhagen, Denmark',
    ),
  ];

  // Step 4 — "You're Hired".
  static const hiredName = 'Mark';

  // Reward popup after Start Earning (Figma 24538:75265).
  static const rewardPoints = 1000;
  static const countdown = [('22', 'DAYS'), ('12', 'HRS'), ('34', 'MIN'), ('43', 'SEC')];
  static const contactPerson = 'Gary Vee';
  static const contactPhone = '+45 60 93 40 12';

  // Job details "Offer Accepted" — Company Detail section.
  static const acceptedCompany = 'Group Tømre rog Snedker';
  static const acceptedEmail = 'companyname@gmail.com';

  /// "Job description" preview while the block is closed.
  static const descriptionPreview =
      'We are looking for experienced and motivated Carpenters to join our growing team...';
}

/// One input on "Update Your Information".
class SubmitField {
  const SubmitField({required this.label, required this.placeholder, required this.filledValue});

  final String label;
  final String placeholder;
  final String filledValue;
}
