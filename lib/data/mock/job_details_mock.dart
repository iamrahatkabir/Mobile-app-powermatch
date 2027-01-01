import '../../components/pm_icon.dart';

/// One task category ("Task That You Will Do").
class TaskCategory {
  const TaskCategory({required this.name, required this.tasks, this.mustHave = false});

  final String name;
  final List<String> tasks;
  final bool mustHave;
}

/// One icon row. Shows [value] as text, or [pills] as chips.
class DetailInfo {
  const DetailInfo({
    required this.icon,
    required this.label,
    this.value,
    this.pills,
    this.alignTop = false,
  });

  final String icon;
  final String label;
  final String? value;
  final List<String>? pills;

  /// Figma aligns some rows to the top instead of the centre.
  final bool alignTop;
}

/// Mock values for "Matches Details" — interview (Figma 11447:149541).
class JobDetailsMock {
  static const title = 'Carpenter';
  static const city = 'Copenhagen';
  static const salary = '290 DKK';

  /// 290 DKK × 37 hours a week × 52 weeks ÷ 12 months = 46,497, rounded.
  static const monthlySalary = '46,500 DKK';
  static const monthlySalaryRow = DetailInfo(
    icon: PmIcons.moneyTime,
    label: 'Monthly Salary (37 hours a week)',
    value: '$monthlySalary approx.',
  );
  static const matchPercent = 88;

  static const description =
      'We are looking for experienced and motivated Carpenters to join our growing team. As a carpenter, you will be responsible for building, installing, and repairing wooden structures and fixtures on various construction sites. The ideal candidate should be detail-oriented, skilled in using both hand and power tools, and able to work independently or as part of a team.';

  static const responsibilities = [
    'Take precise measurements and craft wooden structures with attention to detail.',
    'Read and follow blueprints, drawings, and work plans accurately.',
    'Install doors, windows, floors, cabinets, and other wooden fittings neatly and safely.',
    'Maintain and repair existing structures when needed.',
    'Work efficiently both independently and in collaboration with team members.',
    'Follow safety guidelines and maintain a clean, organized workspace.',
  ];

  static const tasks = [
    TaskCategory(
      name: 'Renovering',
      mustHave: true,
      tasks: ['Beklædning', 'Gulvreparation og udskiftning', 'Nedrivning og tilretning'],
    ),
    // Collapsed in Figma; items taken from the Tilbygninger job card.
    TaskCategory(name: 'Tilbygninger', tasks: ['Beklædning']),
  ];

  static const jobPreference = [
    DetailInfo(icon: PmIcons.moneyTime, label: 'Hourly Rate', value: '290 DKK'),
    DetailInfo(icon: PmIcons.calendar2, label: 'Start Date ', value: '2 Weeks'),
    DetailInfo(icon: PmIcons.briefcaseTick, label: 'Min. Years of Expereince', value: '3 years '),
    DetailInfo(
      icon: PmIcons.location,
      label: 'Job Location',
      value: '4517 Purdy Crescent, Arthur, Denmark',
    ),
  ];

  static const candidateRequirements = [
    DetailInfo(icon: PmIcons.user, label: 'Age range', value: '18 - 24 years old'),
    DetailInfo(icon: PmIcons.location, label: 'Cities', pills: ['Copanhage', 'Aalborg']),
    DetailInfo(
      icon: PmIcons.teacher,
      label: 'Required Courses',
      pills: ['Journey techniques 101', 'Measuring & Cuting Wood'],
    ),
  ];

  static const commute = [
    DetailInfo(icon: PmIcons.driving, label: 'Commute Distance', value: '60 minutes'),
    DetailInfo(
      icon: PmIcons.bus,
      label: 'Commute Option',
      value: 'Carpooling from day one – wants a company car within a few weeks',
    ),
    DetailInfo(icon: PmIcons.personalcard, label: 'License Card', value: 'Yes', alignTop: true),
    DetailInfo(icon: PmIcons.car, label: 'Company Car', value: 'In a few weeks'),
  ];

  static const benefits = [
    DetailInfo(
      icon: PmIcons.moneySend,
      label: 'Company Benefit',
      pills: ['Paid Time Off (PTO)', 'Bonuses and Incentives'],
      alignTop: true,
    ),
    DetailInfo(
      icon: PmIcons.people,
      label: 'How are you working',
      pills: ['In Teams', 'Alone'],
      alignTop: true,
    ),
  ];

  static const interviewDate = '24 May 2025, time 15:00 - 16:00';

  // Interview invitation sheet after "Confirm Interview" (Figma 24562:85127).
  static const inviteTitle = 'Ready for Your Invitation?';
  static const inviteText =
      'You are invited to an interview by the company, approve your invitation';
  static const inviteDate = '20 May 2024';
  static const inviteTime = '15:00 - 16:00';
  static const inviteType = 'Phone Call Interview';

  // ── Offer / Offer Accepted versions (Figma 15683:27755, 15725:67132) ──

  static const offerJobPreference = [
    DetailInfo(icon: PmIcons.moneyTime, label: 'Hourly Rate', value: '290 DKK'),
    DetailInfo(icon: PmIcons.calendar2, label: 'Start Date ', value: '2 Weeks'),
    DetailInfo(icon: PmIcons.briefcaseTick, label: 'Min. Years of Expereince', value: '3 years '),
  ];

  static const offerCommute = [
    DetailInfo(icon: PmIcons.driving, label: 'Commute Distance', value: '60 minutes'),
    DetailInfo(
      icon: PmIcons.bus,
      label: 'Commute Option',
      value: 'Carpooling from day one – wants a company car within a few weeks',
    ),
    DetailInfo(icon: PmIcons.personalcard, label: 'License Card', pills: ['Yes'], alignTop: true),
    DetailInfo(icon: PmIcons.car, label: 'Company Car', value: 'In a few weeks'),
  ];

  static const offerBenefits = [
    DetailInfo(
      icon: PmIcons.calendar2,
      label: 'Company Benefit',
      pills: ['Paid Time Off (PTO)', 'Bonuses and Incentives'],
      alignTop: true,
    ),
    DetailInfo(
      icon: PmIcons.calendar2,
      label: 'How are you working',
      pills: ['In Teams', 'Alone'],
      alignTop: true,
    ),
  ];
}
