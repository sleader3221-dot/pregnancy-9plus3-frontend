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
}
