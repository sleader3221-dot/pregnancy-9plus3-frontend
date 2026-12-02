// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => '9+3 Care';

  @override
  String get warningSignsTitle => 'Warning signs';

  @override
  String get homeTitle => 'Home';

  @override
  String get footerDisclaimer =>
      'Educational information, not a diagnosis. Follow your doctor, nurse or ASHA\'s advice.';

  @override
  String get pendingClinicalReview => 'Pending clinical review';

  @override
  String get doNotWaitTitle => 'Do not wait for the app';

  @override
  String get doNotWaitBody => 'Go to the hospital or call now.';

  @override
  String get warningSignsCardBody =>
      'Bleeding, severe pain, fits, fever and other urgent signs. Opens instantly, even offline.';

  @override
  String get openWarningSigns => 'Open warning signs';

  @override
  String get galleryTitle => 'Component gallery';

  @override
  String get statusGiven => 'Given';

  @override
  String get statusDue => 'Due';

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get statusUpcoming => 'Upcoming';

  @override
  String get statusNotApplicable => 'Not applicable';

  @override
  String get primaryAction => 'Primary action';

  @override
  String get secondaryAction => 'Secondary action';

  @override
  String get sampleOverline => 'Section label';

  @override
  String get sampleTitle => 'Card title';

  @override
  String get sampleBody =>
      'Body text is at least 16 sp and wraps at 200 % text scale.';

  @override
  String get stagePregnancyLabel => 'Pregnancy';

  @override
  String get stageBirthLabel => 'Birth';

  @override
  String get stageInfantLabel => '0–12 months';

  @override
  String get stageToddlerLabel => '1–3 years';

  @override
  String callNumber(String number) {
    return 'Call $number';
  }

  @override
  String callContact(String name) {
    return 'Call $name';
  }

  @override
  String get languageNameEn => 'English';

  @override
  String get languageNameKn => 'ಕನ್ನಡ';

  @override
  String get languageNameHi => 'हिन्दी';

  @override
  String get languageNameUr => 'اردو';

  @override
  String get onbLanguageTitle => 'Choose your language';

  @override
  String get onbLanguageBody => 'You can change this later in Settings.';

  @override
  String get onbPrivacyTitle => 'Your privacy';

  @override
  String get onbPrivacyBody =>
      '9+3 Care keeps your information only on this phone, locked with encryption. Nothing is sent to the internet. You can see, export or delete everything at any time from the Privacy centre.';

  @override
  String get onbPrivacyPoint1 =>
      'We ask only for what helps your care, and explain why.';

  @override
  String get onbPrivacyPoint2 =>
      'The app informs, reminds and records. It does not diagnose or prescribe.';

  @override
  String get onbPrivacyPoint3 =>
      'In an emergency, do not wait for the app: go to the hospital or call.';

  @override
  String get onbConsentTitle => 'Your consent';

  @override
  String get onbConsentBody =>
      'Choose what the app may do. You can change this any time.';

  @override
  String get consentCoreTitle => 'Store my care information on this phone';

  @override
  String get consentCoreBody =>
      'Needed to show your pregnancy week, visits and records.';

  @override
  String get consentRemindersTitle => 'Send me reminders';

  @override
  String get consentRemindersBody =>
      'Visit, vaccine and check-in reminders. You control how many.';

  @override
  String get consentRequired => 'This is needed to use the app.';

  @override
  String get onbDatesTitle => 'Your pregnancy dates';

  @override
  String get onbDatesBody =>
      'Enter the first day of your last period (LMP), or the due date your doctor or nurse gave you. A clinician\'s date is always used first.';

  @override
  String get lmpLabel => 'First day of last period (LMP)';

  @override
  String get eddClinicianLabel => 'Due date from doctor/nurse (EDD)';

  @override
  String get selectDate => 'Select date';

  @override
  String get changeDate => 'Change';

  @override
  String get clearDate => 'Clear';

  @override
  String get datesWhy =>
      'Why we ask: to show your pregnancy week and remind you about check-ups.';

  @override
  String get dateErrorFuture => 'This date is in the future. Please check it.';

  @override
  String get dateErrorTooOld =>
      'This date is more than 44 weeks ago. Please check it, or ask your health worker.';

  @override
  String get dateErrorTooFar =>
      'This due date is more than 40 weeks away. Please check it.';

  @override
  String get datesRequired => 'Please enter your LMP or your due date.';

  @override
  String get onbProfileTitle => 'About you';

  @override
  String get nameLabel => 'Your name';

  @override
  String get nameWhy => 'Used only to greet you in the app.';

  @override
  String get nameRequired => 'Please enter a name.';

  @override
  String get ageLabel => 'Age in years (optional)';

  @override
  String get ageWhy => 'Helps you and your health worker read your records.';

  @override
  String get ageInvalid => 'Please enter an age between 10 and 60.';

  @override
  String get districtLabel => 'District (optional)';

  @override
  String get districtWhy => 'Some vaccines (like JE) depend on your district.';

  @override
  String get stateLabel => 'State (optional)';

  @override
  String get phoneLabel => 'Phone number (optional)';

  @override
  String get phoneWhy =>
      'Only stored on this phone. Not needed to use the app.';

  @override
  String get onbHistoryTitle => 'Medical history (optional)';

  @override
  String get onbHistoryBody =>
      'You can skip this. It helps you keep notes to show your clinician.';

  @override
  String get historyConditions => 'Health conditions';

  @override
  String get historyAllergies => 'Allergies';

  @override
  String get historyMedicines => 'Medicines you take (as prescribed)';

  @override
  String get historyComplications => 'Problems in earlier pregnancies';

  @override
  String get gravidaLabel =>
      'Number of pregnancies including this one (optional)';

  @override
  String get startJourney => 'Start my care journey';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get skip => 'Skip';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String greeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get pregnancyJourney => 'Pregnancy journey';

  @override
  String weekTrimester(int week, String trimester) {
    return 'Week $week • $trimester';
  }

  @override
  String get trimester1 => '1st trimester';

  @override
  String get trimester2 => '2nd trimester';

  @override
  String get trimester3 => '3rd trimester';

  @override
  String gestationalAge(int weeks, int days) {
    return '${weeks}w ${days}d pregnant';
  }

  @override
  String dueDate(String date) {
    return 'Due date: $date';
  }

  @override
  String get eddSourceLmp => 'Calculated from your LMP';

  @override
  String get eddSourceClinician => 'Confirmed by your clinician';

  @override
  String get nextVisit => 'Next visit';

  @override
  String get noVisitPlanned => 'No visit planned yet';

  @override
  String get addVisitHint => 'Add the date your clinic gave you';

  @override
  String visitInDays(String type, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'in $days days',
      one: 'tomorrow',
      zero: 'today',
    );
    return '$type • $_temp0';
  }

  @override
  String get today => 'Today';

  @override
  String get todayItems => 'Hydration • Mood check • Rest';

  @override
  String get quickAccess => 'Quick access';

  @override
  String get myHealth => 'My health';

  @override
  String get baby => 'Baby';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get thisWeek => 'This week';

  @override
  String get openWeek => 'Read this week';

  @override
  String weekTitle(int week) {
    return 'Week $week';
  }

  @override
  String weekOf40(int week) {
    return 'Week $week of 40';
  }

  @override
  String get stageEarly => 'Early pregnancy';

  @override
  String get stageMiddle => 'Middle pregnancy';

  @override
  String get stageLate => 'Late pregnancy';

  @override
  String get cardBaby => 'Baby this week';

  @override
  String get cardBody => 'Your body';

  @override
  String get cardEat => 'Eat well';

  @override
  String get cardAppointments => 'Appointments';

  @override
  String get cardHabit => 'Healthy habit';

  @override
  String get cardMovements => 'Movements';

  @override
  String get cardWarning => 'Warning signs';

  @override
  String get cardReassurance => 'A reassuring reminder';

  @override
  String get cardMyth => 'Myth or fact?';

  @override
  String get previousWeek => 'Previous week';

  @override
  String get nextWeek => 'Next week';

  @override
  String get pastDueBanner =>
      'Past your due date — follow your hospital\'s plan.';

  @override
  String get contactMaternityUnit => 'Contact your maternity unit';

  @override
  String get contactMaternityUnitBody =>
      'You are more than 42 weeks pregnant by these dates. Please contact your maternity unit today.';

  @override
  String get tipsForEveryWeek => 'Helpful tips for every week';

  @override
  String get aboutWeeks => 'How pregnancy weeks are counted';

  @override
  String get showWarningSigns => 'Show all warning signs';

  @override
  String get warningListPregnancy => 'Pregnancy';

  @override
  String get warningListPostnatal => 'Mother after birth';

  @override
  String get warningListNewborn => 'Baby / child';

  @override
  String callEmergency(String number) {
    return 'Call emergency $number';
  }

  @override
  String get yourContacts => 'Your emergency contacts';

  @override
  String get addEmergencyContact => 'Add emergency contact';

  @override
  String get contactLabel => 'Name or relation';

  @override
  String get contactPhone => 'Phone number';

  @override
  String get contactPrimary => 'Main contact';

  @override
  String get phoneInvalid => 'Please enter a valid phone number.';

  @override
  String get mentalHealthHelp =>
      'If you have these thoughts or feel unable to cope, you are not alone. Talk to someone now.';

  @override
  String callHelpline(String number) {
    return 'Call helpline $number';
  }

  @override
  String get movementAlert =>
      'If movements are less than usual, stopped or changed, contact your maternity unit immediately. Do not wait until the next day.';

  @override
  String get callFailed =>
      'Could not start the call. Please dial the number yourself.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSetting => 'Language';

  @override
  String get menu => 'Menu';

  @override
  String get loading => 'Loading…';

  @override
  String get notSet => 'Not set';

  @override
  String get visitTypeAnc => 'ANC appointment';

  @override
  String get visitTypePnc => 'Postnatal check (PNC)';

  @override
  String get visitTypeTest => 'Test';

  @override
  String get visitTypeScan => 'Scan';

  @override
  String get visitTypeOther => 'Other visit';

  @override
  String ageDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String ageWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String ageYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
      zero: '',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String childStageTitle(String name, String age) {
    return '$name • $age';
  }

  @override
  String correctedAge(String age) {
    return 'Corrected age: $age (born early; used for growth and milestones)';
  }

  @override
  String get childJourney => 'Child journey';

  @override
  String get journeyComplete =>
      '3rd birthday reached — the care journey summary is ready.';

  @override
  String mythLine(String text) {
    return 'Myth: $text';
  }

  @override
  String factLine(String text) {
    return 'Fact: $text';
  }

  @override
  String get channelCritical => 'Urgent follow-ups';

  @override
  String get channelCare => 'Visits and vaccines';

  @override
  String get channelWellness => 'Daily check-ins';

  @override
  String get notifVisitTitle => 'Visit tomorrow';

  @override
  String notifVisitBody(String visit) {
    return '$visit is tomorrow.';
  }

  @override
  String get notifVaccineDueTitle => 'Vaccine due';

  @override
  String notifVaccineDueBody(String vaccine) {
    return '$vaccine is due. Your vaccination card is the official record.';
  }

  @override
  String get notifVaccineOverdueTitle => 'Vaccine overdue';

  @override
  String notifVaccineOverdueBody(String vaccine) {
    return '$vaccine is overdue. Ask your health worker.';
  }

  @override
  String get notifWellnessTitle => 'Daily check-in';

  @override
  String get notifWellnessBody =>
      'How are you today? Log water, mood and rest.';

  @override
  String get notifCustomTitle => 'Reminder';

  @override
  String get notifWarningTitle => 'Follow-up on a warning sign';

  @override
  String get notifWarningBody =>
      'You recorded a warning sign. If you have not been seen yet, go to the hospital or call now.';

  @override
  String notifDigestTitle(int count) {
    return '$count more reminders today';
  }

  @override
  String get permissionTitle => 'Allow reminders?';

  @override
  String get permissionBody =>
      '9+3 Care can remind you about visits, vaccines and check-ins. Reminders are created on this phone only. You can change how many you get at any time.';

  @override
  String get permissionAllow => 'Allow';

  @override
  String get permissionNotNow => 'Not now';

  @override
  String get notificationsOff =>
      'Notifications are off. Reminders will not appear.';

  @override
  String get turnOn => 'Turn on';

  @override
  String get ancTitle => 'Visits & checks';

  @override
  String get ancSuggested => 'Common check timings';

  @override
  String get ancSuggestedBody =>
      'From your due date. Your clinic may use a different schedule based on your needs.';

  @override
  String ancWindow(String start, String end) {
    return '$start – $end';
  }

  @override
  String get ancAddToVisits => 'Add to my visits';

  @override
  String get ancMyVisits => 'My visits';

  @override
  String get ancNoVisits =>
      'No visits yet. Add the dates your clinic gives you.';

  @override
  String get ancAddVisit => 'Add visit';

  @override
  String get ancEditVisit => 'Edit visit';

  @override
  String get ancVisitDate => 'Date';

  @override
  String get ancVisitType => 'Type';

  @override
  String get ancNotes => 'Notes (optional)';

  @override
  String get ancMarkDone => 'Mark as done';

  @override
  String get ancClinicianAdvice => 'What your clinician advised (optional)';

  @override
  String ancDone(String date) {
    return 'Done on $date';
  }

  @override
  String get ancUpcoming => 'Upcoming';

  @override
  String get ancPast => 'Past';

  @override
  String get ancWindowPassed => 'Window passed';

  @override
  String get ancWindowNow => 'Now';

  @override
  String get ancWindowLater => 'Later';

  @override
  String get remindersUpcoming => 'Coming up';

  @override
  String get remindersNone => 'No reminders planned.';

  @override
  String get remindersAdd => 'Add my own reminder';

  @override
  String get reminderNote => 'What to remind you about';

  @override
  String get reminderDateTime => 'Date and time';

  @override
  String get reminderPriority => 'Priority';

  @override
  String get priorityCritical => 'Important';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityLow => 'Low';

  @override
  String get remindersMine => 'My reminders';

  @override
  String get remindersSettings => 'How many reminders';

  @override
  String get wellnessRemindersToggle => 'Daily check-in reminders';

  @override
  String dailyCapLabel(int count) {
    return 'At most $count reminders a day (others are combined)';
  }

  @override
  String get quietHours => 'Quiet hours';

  @override
  String quietHoursValue(String start, String end) {
    return '$start – $end';
  }

  @override
  String get quietHoursHelp =>
      'No reminders appear during quiet hours. They wait until the morning.';

  @override
  String get remindersConsentOff =>
      'You have not allowed reminders. You can allow them in the Privacy centre.';

  @override
  String get navHome => 'Home';

  @override
  String get navJourney => 'Journey';

  @override
  String get navLog => 'Log';

  @override
  String get navBaby => 'Baby';

  @override
  String get navMore => 'More';

  @override
  String get wordmarkPregnancy => 'Pregnancy';

  @override
  String get welcomeTagline =>
      'Healthy mother. Happy baby.\nA healthier tomorrow.';

  @override
  String get welcomeJourney =>
      'From 9 months of pregnancy to 3 years of your child\'s growth';

  @override
  String get getStarted => 'Get started';

  @override
  String get homeSubtitle => 'A healthy journey together';

  @override
  String trimesterInBrackets(String trimester) {
    return '($trimester)';
  }

  @override
  String get seeBabyGrowth => 'See baby growth';

  @override
  String weekProgressLabel(int week) {
    return 'Pregnancy progress: week $week of 40';
  }

  @override
  String get careOverview => 'Your care overview';

  @override
  String get tileLogTitle => 'Log BP & weight';

  @override
  String get tileLogBody => 'Track your health';

  @override
  String get tileNutritionTitle => 'Nutrition & diet';

  @override
  String get tileNutritionBody => 'Eat well this week';

  @override
  String get tileCarePlanTitle => 'Care plan';

  @override
  String get tileCarePlanBody => 'Visits & checks';

  @override
  String get tileBabyTitle => 'Know your baby';

  @override
  String get tileBabyBody => 'Growth & milestones';

  @override
  String visitDateLine(String date) {
    return 'Date: $date';
  }

  @override
  String inDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'in $days days',
      one: 'tomorrow',
      zero: 'today',
    );
    return '$_temp0';
  }

  @override
  String get view => 'View';

  @override
  String get dailyTip => 'Your daily tip';

  @override
  String get todayCheckIn => 'Today\'s check-in';

  @override
  String get quickBabyDevelopment => 'Baby development';

  @override
  String get quickNutrition => 'Nutrition guide';

  @override
  String get quickVaccines => 'Vaccination schedule';

  @override
  String get seeAll => 'See all';

  @override
  String get getHelp => 'Get help';

  @override
  String get supportNotDiagnosis => 'Support • not diagnosis';

  @override
  String get profileTitle => 'My profile';

  @override
  String get momToBe => 'Mom-to-be';

  @override
  String get statWeeks => 'Weeks';

  @override
  String get statWeight => 'Weight';

  @override
  String get statDaysToGo => 'Days to go';

  @override
  String weightKg(String kg) {
    return '$kg kg';
  }

  @override
  String get healthBackground => 'Health background (as reported)';

  @override
  String get nothingRecorded => 'Nothing recorded';

  @override
  String get careTeam => 'My care team';

  @override
  String get careTeamEmpty => 'Add the people you would call in an emergency.';

  @override
  String get moreSection => 'More';

  @override
  String get journeyTitle => 'Your journey';

  @override
  String get journeySubtitle =>
      'The app changes its guidance as your family moves through life stages.';

  @override
  String get journeyPregnancyBody => 'Week-by-week & trimester';

  @override
  String get journeyBirthBody => 'Birth details & transition';

  @override
  String get journeyInfantBody => 'Vaccines, feeding, growth';

  @override
  String get journeyToddlerBody => 'Milestones, safety, routine';

  @override
  String get youAreHere => 'You are here';

  @override
  String get weekByWeek => 'Week by week';

  @override
  String get carePlanBody => 'Visit calendar and reminders';

  @override
  String get logTitle => 'How are you today?';

  @override
  String get logSubtitle => 'Track your daily health and wellness';

  @override
  String get bpAndWeight => 'Blood pressure & weight';

  @override
  String get bpLabel => 'BP';

  @override
  String get bpUnit => 'mmHg';

  @override
  String bpValue(int systolic, int diastolic) {
    return '$systolic/$diastolic';
  }

  @override
  String get weightLabel => 'Weight';

  @override
  String get systolicLabel => 'Upper number (systolic)';

  @override
  String get diastolicLabel => 'Lower number (diastolic)';

  @override
  String get weightKgLabel => 'Weight in kg';

  @override
  String get tapToAdd => 'Tap to add';

  @override
  String get invalidNumber => 'Please check this number.';

  @override
  String get anySymptoms => 'Any symptoms?';

  @override
  String get urgentSymptoms => 'Urgent signs…';

  @override
  String get moodEnergy => 'Mood & energy';

  @override
  String get moodHappy => 'Happy';

  @override
  String get moodCalm => 'Calm';

  @override
  String get moodTired => 'Tired';

  @override
  String get moodSad => 'Sad';

  @override
  String get sleepLabel => 'Sleep';

  @override
  String sleepHours(int hours) {
    return '$hours h';
  }

  @override
  String get waterLabel => 'Water';

  @override
  String waterGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glasses',
      one: '1 glass',
      zero: 'No glasses yet',
    );
    return '$_temp0';
  }

  @override
  String glassNumber(int number) {
    return 'Glass $number';
  }

  @override
  String get saveLog => 'Save today\'s log';

  @override
  String get logSaved => 'Saved. Thank you for checking in.';

  @override
  String get logEmpty => 'Add at least one entry to save.';

  @override
  String get bpContactClinicTitle => 'Contact your clinic today';

  @override
  String lastReading(String value, String date) {
    return 'Last: $value · $date';
  }

  @override
  String get babyTitle => 'Know your baby';

  @override
  String get afterBirth => 'After birth';

  @override
  String get vaccineSchedule => 'Vaccination schedule';

  @override
  String get vaccineTrackerNote =>
      'A personal tracker. Your MCP / vaccination card is the official record.';

  @override
  String get inPregnancy => 'In pregnancy';

  @override
  String get atBirth => 'At birth';

  @override
  String get growthAfterBirth =>
      'Growth and milestone tracking starts after your baby is born.';

  @override
  String get endemicNote => 'Only in some districts';

  @override
  String get weekShort => 'Week';

  @override
  String get careProfileTitle => 'Create your care profile';
}
