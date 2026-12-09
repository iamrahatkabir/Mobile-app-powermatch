/// One numbered clause, e.g. "1.1 Parties to the Agreement".
/// [bullets] + [after] are only used by clauses with a list (6.4).
class ContractClause {
  const ContractClause(this.title, this.body, {this.bullets, this.after});

  final String title;
  final String body;
  final List<String>? bullets;
  final String? after;
}

/// One section, e.g. "1. EMPLOYMENT".
class ContractSection {
  const ContractSection(this.title, this.clauses);

  final String title;
  final List<ContractClause> clauses;
}

/// One signature card ("Company" / "Candidate").
class ContractSignature {
  const ContractSignature({
    required this.party,
    required this.nameLabel,
    required this.name,
    required this.dateTime,
    required this.ipAddress,
  });

  final String party;
  final String nameLabel;
  final String name;
  final String dateTime;
  final String ipAddress;
}

/// Mock employment contract (Figma "Sign Contract", 15725:55634).
class ContractMock {
  static const title = 'Employment contract between Power Group ApS and Dennis Holm';

  static const sections = [
    ContractSection('1. EMPLOYMENT', [
      ContractClause(
        '1.1 Parties to the Agreement',
        'This employment contract has been entered into between PowerMatch ApS, located at Njalsgade 21F, 2nd floor, 2300 Copenhagen, CVR no. 44392135 (hereinafter referred to as the "Company") and  Dennis Holm, resident at Nykøbingvej 208, 4800 Nykøbing F with CPR no. 0304802715 (hereinafter referred to as the "Employee").',
      ),
      ContractClause(
        '1.2 Position',
        'The employee is employed in the position of Carpenter. The employee will perform his work for the user company, Tømrerfirmaet Kaj Olsen og Leif Pedersen ApS (hereinafter referred to as "the Customer").',
      ),
      ContractClause(
        '1.3 Labor Standards',
        "The employee undertakes to carry out his work in accordance with professional standards, the Company's and the Customer's policies and procedures, as well as the legislation in the area. The employee is expected to maintain a high degree of professionalism and to contribute positively to the workplace environment and culture.",
      ),
      ContractClause(
        '1.4 Collective agreement',
        'For the employment relationship, the Industrial Agreement (concluded between DIO I and CO-industri) and any local agreements and customs in Power Match and at the user company apply. This includes agreements on salary, working hours, holiday, sickness and termination.',
      ),
    ]),
    ContractSection('2. WORKING TIME', [
      ContractClause(
        '2.1 Workplace',
        "The employee's primary workplace is located at -. However, the employee may be asked to work in other locations according to the Customer's needs and agreement.",
      ),
      ContractClause(
        '2.2 Start date',
        "The employment relationship and the Employee's duty to work will begin on 28/06/2024 at 07:00.",
      ),
      ContractClause(
        '2.3 Working hours',
        "The employee's normal working hours are from 07:00 - 16:00, Monday to Friday. Overtime payment, delayed time allowance, allowance for work in shifts, are paid according to the rules on this in the Industrial Agreement, unless the user company has other local agreements and customs.",
      ),
      ContractClause(
        '2.4 Weekly Working Hours',
        'The employee is employed full-time, where the weekly working hours are basically 37 hours, with the possibility of additional hours as needed. This working time includes breaks. If there is a need for changes in the weekly working hours, this will be announced by the Company in accordance with applicable legislation and agreements.',
      ),
    ]),
    ContractSection('3. SALARY AND TIME REGISTRATION', [
      ContractClause('3.1 Hourly wage', 'The employee receives a fixed hourly wage of DKK 290.'),
      ContractClause(
        '3.2 Time registration',
        "The employee is responsible for reporting working hours, including sick days, breaks and days off, no later than every Friday before 16:00 for the past week via the Company's time registration system, app.powermatch.dk.",
      ),
      ContractClause(
        '3.3 Registration Consequences',
        'If the Employee does not register his hours in a timely manner, these hours will be carried over to the next registration period. If the Employee fails to register his hours completely, the Company will not be able to pay wages for the period in question.',
      ),
      ContractClause(
        '3.4 Salary payment and Bank details',
        "The salary is paid monthly to the Employee's bank account. The employee has provided the following bank details: Reg. number: 6695 and Account number: 1013429630. The pay period runs from the 21st to the 20th of the following month, with payment on the last working day of the month.",
      ),
      ContractClause(
        '3.5 Tax information',
        "The company receives the Employee's tax information directly from SKAT. The employee is responsible for the correct tax card being available from SKAT for the relevant pay period.",
      ),
      ContractClause(
        '3.6 G-days',
        'The Employee is entitled to payment for the first two days of unemployment (G-days) after a period of employment with the Company, provided that the Employee is unemployed, a member of an A fund and meets the requirements laid down by legislation. To be eligible, the Employee must have worked at least 74 hours through the Company within the last four weeks prior to the leave days. The employee must notify the Company of his/her absence and complete the necessary documents to claim G-days.',
      ),
    ]),
    ContractSection('4. EXPENSES', [
      ContractClause(
        '4.1 Work-related Expenses',
        'All expenses incurred during working hours and at the workplace are the responsibility of the Customer. Agreements regarding the coverage of such expenses must be made directly between the Employee and the Customer.',
      ),
      ContractClause(
        '4.2 Outlay handling',
        'The employee must secure approval from the Customer for all outlays made in a work context. Reimbursement of approved outlays is handled directly between the Employee and the Customer. The employee is responsible for presenting relevant documentation to the Customer.',
      ),
      ContractClause(
        '4.3 Handling of overuse',
        'Any overuse of materials or resources must be reported to both the Company and the Customer. The employee may be held liable for costs related to negligent or intentional overuse.',
      ),
      ContractClause(
        '4.4 Theft and damage',
        'The employee is responsible for looking after the tools, materials and equipment made available by the Company or the Customer. In the event of theft, loss or damage as a result of negligence, the Employee may be held financially responsible. All incidents must be reported immediately to the Company and the Customer.',
      ),
    ]),
    ContractSection('5. HOLIDAY', [
      ContractClause(
        '5.1 Holiday accrual and rights',
        'The employee earns the right to paid holiday in accordance with the Holiday Act and the Industrial Agreement. The employee is entitled to holiday allowance corresponding to 12.5% of the total salary.',
      ),
      ContractClause(
        '5.2 Holding a holiday',
        'Planning and holding holidays must be coordinated between the Employee, the Company and the Customer. To ensure minimal disruption to work processes, the Employee must give notice of planned holiday with sufficient notice. It is recommended that holiday plans be agreed and approved as early as possible.',
      ),
    ]),
    ContractSection('6. DISEASE', [
      ContractClause(
        '6.1 Notification of illness',
        'In the event of illness, the Employee must notify his immediate superior at the Company and the relevant contact person at the Customer no later than 1 hour before the scheduled start of work. For day shifts, this must be done no later than 07:00, for evening shifts no later than 12:00, and for night shifts no later than 14:00. Failure to report sick on time may result in disciplinary consequences, including possible dismissal.',
      ),
      ContractClause(
        '6.2 Health information',
        'The employee confirms to have informed the Company of any current or previous health conditions or chronic conditions that may affect the ability to work. Failure to inform about such matters may be considered a material breach of the employment relationship and may result in dismissal.',
      ),
      ContractClause(
        '6.3 Documentation for Illness',
        "In the event of prolonged or repeated illness, the Company may request documentation, such as a medical certificate. If documentation cannot be produced, it may affect the Employee's right to sick pay and may also lead to dismissal.",
      ),
      ContractClause(
        '6.4 Sickness absence and Sickness allowance',
        'The employee is entitled to sickness benefits from the Company in accordance with the applicable rules in the Sickness Benefits Act, provided that the following conditions are met:',
        bullets: [
          'Be employed by the Company for at least 8 weeks.',
          'Have worked at least 74 hours at the Company within the 8 weeks before the start of the sick leave.',
          "Comply with the company's procedures for reporting sickness and documentation.",
        ],
        after: "If these conditions are not met, the Employee may be entitled to sickness benefits from the public sector. The company will report the Employee's sick leave to the public authorities to facilitate this process.",
      ),
      ContractClause(
        '6.5 Sick calls',
        'In the event of prolonged illness, the Company may call the Employee to a sick call to discuss the situation and plan a return to work.',
      ),
    ]),
    ContractSection('7. PENSION', [
      ContractClause(
        '7.1',
        'In accordance with the Industrial Agreement, an occupational pension has been agreed for the Employee. Contributions to the occupational pension are shared between the Company and the Employee according to the rules and percentages set out in the collective agreement.',
      ),
    ]),
    ContractSection('8. CONFIDENTIALITY', [
      ContractClause(
        '8.1',
        'The Employee undertakes to maintain the confidentiality of all trade secrets and other confidential information relating to the Company and the Customer, which the Employee becomes aware of in connection with his work.',
      ),
      ContractClause(
        '8.2',
        'This obligation applies both during the employment relationship and after its termination. Unauthorized disclosure of such information may result in legal consequences.',
      ),
      ContractClause(
        '8.3',
        'The employee must take all necessary precautions to prevent the accidental disclosure or dissemination of confidential information.',
      ),
    ]),
    ContractSection('9. DURATION', [
      ContractClause(
        '9.1 Trial period',
        "The employment relationship between the Employee and the Company starts from 28/06/2024 and includes a trial period of 518 hours. During this period, the Employee's performance and suitability will be evaluated.",
      ),
      ContractClause(
        '9.2 Notice of termination during the Trial Period',
        'During the trial period, the employment relationship can be terminated by both the Employee and the Company with termination without notice at the end of one working day, unless otherwise agreed in the applicable collective agreement.',
      ),
      ContractClause(
        '9.3 Possibility of permanent employment with the Customer',
        "After the end of the trial period, the Employee's performance will be assessed and there may be an opportunity for permanent employment with the Customer. It must be emphasized that such permanent employment is not guaranteed. If the Employee becomes permanently employed by the Customer, the Employee and the Customer must internally agree and draw up a new employment contract.",
      ),
      ContractClause(
        '9.4 Obligations on Termination of Employment',
        'Regardless of whether the employment relationship ends at the end of the trial period or later, the Employee is obliged to return all Company property, including but not limited to equipment, documents and any confidential information, in good condition.',
      ),
    ]),
    ContractSection('10. OTHER TERMS', [
      ContractClause(
        '10.1',
        "Should the Candidate experience a work-related injury, he or she is protected by the workplace's liability and professional injury insurance. Notification of the damage to the Work Injury Insurance is handled by the Customer. It is important that the Candidate also informs the Company of any occupational injuries.",
      ),
      ContractClause(
        '10.2',
        'The use of alcohol or other drugs during working hours is strictly prohibited and will result in immediate dismissal from both the workplace and the Company.',
      ),
      ContractClause(
        '10.3',
        'Theft at the workplace will result in an immediate police report and dismissal from the workplace.',
      ),
      ContractClause(
        '10.4',
        'The candidate must comply with all workplace guidelines, including rules for safety, dress, smoking, breaks and the like. This also includes compliance with safety and working environment regulations as well as general rules of order.',
      ),
      ContractClause(
        '10.5',
        'In case of uncertainty about safety procedures, either at the Company or the Customer, the Candidate should immediately consult the responsible safety manager or HSE manager at the Customer.',
      ),
    ]),
    ContractSection('11. SIGNATURE', [
      ContractClause(
        '11.1',
        'This contract must be signed by both the Candidate and the Company to confirm understanding and acceptance of the terms and conditions set out.',
      ),
    ]),
  ];

  static const signatures = [
    ContractSignature(
      party: 'Company',
      nameLabel: 'Full Name',
      name: 'William Sagittarius',
      dateTime: '17/06/2024 15:19',
      ipAddress: '83.226.89.142',
    ),
    ContractSignature(
      party: 'Candidate',
      nameLabel: 'Name',
      name: 'Roni Omar',
      dateTime: '17/06/2024 15:43',
      ipAddress: '83.226.89.13',
    ),
  ];
}
