import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
    Locale('ur'),
  ];

  /// App name shown in the launcher and title bar
  ///
  /// In en, this message translates to:
  /// **'9+3 Care'**
  String get appTitle;

  /// Persistent entry to the urgent warning-signs screen
  ///
  /// In en, this message translates to:
  /// **'Warning signs'**
  String get warningSignsTitle;

  /// Home tab label
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @footerDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Educational information, not a diagnosis. Follow your doctor, nurse or ASHA\'s advice.'**
  String get footerDisclaimer;

  /// No description provided for @pendingClinicalReview.
  ///
  /// In en, this message translates to:
  /// **'Pending clinical review'**
  String get pendingClinicalReview;

  /// No description provided for @doNotWaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Do not wait for the app'**
  String get doNotWaitTitle;

  /// No description provided for @doNotWaitBody.
  ///
  /// In en, this message translates to:
  /// **'Go to the hospital or call now.'**
  String get doNotWaitBody;

  /// No description provided for @warningSignsCardBody.
  ///
  /// In en, this message translates to:
  /// **'Bleeding, severe pain, fits, fever and other urgent signs. Opens instantly, even offline.'**
  String get warningSignsCardBody;

  /// No description provided for @openWarningSigns.
  ///
  /// In en, this message translates to:
  /// **'Open warning signs'**
  String get openWarningSigns;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Component gallery'**
  String get galleryTitle;

  /// No description provided for @statusGiven.
  ///
  /// In en, this message translates to:
  /// **'Given'**
  String get statusGiven;

  /// No description provided for @statusDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get statusDue;

  /// No description provided for @statusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get statusOverdue;

  /// No description provided for @statusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get statusUpcoming;

  /// No description provided for @statusNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'Not applicable'**
  String get statusNotApplicable;

  /// No description provided for @primaryAction.
  ///
  /// In en, this message translates to:
  /// **'Primary action'**
  String get primaryAction;

  /// No description provided for @secondaryAction.
  ///
  /// In en, this message translates to:
  /// **'Secondary action'**
  String get secondaryAction;

  /// No description provided for @sampleOverline.
  ///
  /// In en, this message translates to:
  /// **'Section label'**
  String get sampleOverline;

  /// No description provided for @sampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Card title'**
  String get sampleTitle;

  /// No description provided for @sampleBody.
  ///
  /// In en, this message translates to:
  /// **'Body text is at least 16 sp and wraps at 200 % text scale.'**
  String get sampleBody;

  /// No description provided for @stagePregnancyLabel.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get stagePregnancyLabel;

  /// No description provided for @stageBirthLabel.
  ///
  /// In en, this message translates to:
  /// **'Birth'**
  String get stageBirthLabel;

  /// No description provided for @stageInfantLabel.
  ///
  /// In en, this message translates to:
  /// **'0–12 months'**
  String get stageInfantLabel;

  /// No description provided for @stageToddlerLabel.
  ///
  /// In en, this message translates to:
  /// **'1–3 years'**
  String get stageToddlerLabel;

  /// No description provided for @callNumber.
  ///
  /// In en, this message translates to:
  /// **'Call {number}'**
  String callNumber(String number);

  /// No description provided for @callContact.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String callContact(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'kn', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
