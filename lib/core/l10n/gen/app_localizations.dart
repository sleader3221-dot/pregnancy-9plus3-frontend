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

  /// No description provided for @languageNameEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNameEn;

  /// No description provided for @languageNameKn.
  ///
  /// In en, this message translates to:
  /// **'ಕನ್ನಡ'**
  String get languageNameKn;

  /// No description provided for @languageNameHi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageNameHi;

  /// No description provided for @languageNameUr.
  ///
  /// In en, this message translates to:
  /// **'اردو'**
  String get languageNameUr;

  /// No description provided for @onbLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get onbLanguageTitle;

  /// No description provided for @onbLanguageBody.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in Settings.'**
  String get onbLanguageBody;

  /// No description provided for @onbPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your privacy'**
  String get onbPrivacyTitle;

  /// No description provided for @onbPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'9+3 Care keeps your information only on this phone, locked with encryption. Nothing is sent to the internet. You can see, export or delete everything at any time from the Privacy centre.'**
  String get onbPrivacyBody;

  /// No description provided for @onbPrivacyPoint1.
  ///
  /// In en, this message translates to:
  /// **'We ask only for what helps your care, and explain why.'**
  String get onbPrivacyPoint1;

  /// No description provided for @onbPrivacyPoint2.
  ///
  /// In en, this message translates to:
  /// **'The app informs, reminds and records. It does not diagnose or prescribe.'**
  String get onbPrivacyPoint2;

  /// No description provided for @onbPrivacyPoint3.
  ///
  /// In en, this message translates to:
  /// **'In an emergency, do not wait for the app: go to the hospital or call.'**
  String get onbPrivacyPoint3;

  /// No description provided for @onbConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Your consent'**
  String get onbConsentTitle;

  /// No description provided for @onbConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Choose what the app may do. You can change this any time.'**
  String get onbConsentBody;

  /// No description provided for @consentCoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Store my care information on this phone'**
  String get consentCoreTitle;

  /// No description provided for @consentCoreBody.
  ///
  /// In en, this message translates to:
  /// **'Needed to show your pregnancy week, visits and records.'**
  String get consentCoreBody;

  /// No description provided for @consentRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Send me reminders'**
  String get consentRemindersTitle;

  /// No description provided for @consentRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'Visit, vaccine and check-in reminders. You control how many.'**
  String get consentRemindersBody;

  /// No description provided for @consentRequired.
  ///
  /// In en, this message translates to:
  /// **'This is needed to use the app.'**
  String get consentRequired;

  /// No description provided for @onbDatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy dates'**
  String get onbDatesTitle;

  /// No description provided for @onbDatesBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the first day of your last period (LMP), or the due date your doctor or nurse gave you. A clinician\'s date is always used first.'**
  String get onbDatesBody;

  /// No description provided for @lmpLabel.
  ///
  /// In en, this message translates to:
  /// **'First day of last period (LMP)'**
  String get lmpLabel;

  /// No description provided for @eddClinicianLabel.
  ///
  /// In en, this message translates to:
  /// **'Due date from doctor/nurse (EDD)'**
  String get eddClinicianLabel;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @changeDate.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeDate;

  /// No description provided for @clearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearDate;

  /// No description provided for @datesWhy.
  ///
  /// In en, this message translates to:
  /// **'Why we ask: to show your pregnancy week and remind you about check-ups.'**
  String get datesWhy;

  /// No description provided for @dateErrorFuture.
  ///
  /// In en, this message translates to:
  /// **'This date is in the future. Please check it.'**
  String get dateErrorFuture;

  /// No description provided for @dateErrorTooOld.
  ///
  /// In en, this message translates to:
  /// **'This date is more than 44 weeks ago. Please check it, or ask your health worker.'**
  String get dateErrorTooOld;

  /// No description provided for @dateErrorTooFar.
  ///
  /// In en, this message translates to:
  /// **'This due date is more than 40 weeks away. Please check it.'**
  String get dateErrorTooFar;

  /// No description provided for @datesRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your LMP or your due date.'**
  String get datesRequired;

  /// No description provided for @onbProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get onbProfileTitle;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get nameLabel;

  /// No description provided for @nameWhy.
  ///
  /// In en, this message translates to:
  /// **'Used only to greet you in the app.'**
  String get nameWhy;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get nameRequired;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age in years (optional)'**
  String get ageLabel;

  /// No description provided for @ageWhy.
  ///
  /// In en, this message translates to:
  /// **'Helps you and your health worker read your records.'**
  String get ageWhy;

  /// No description provided for @ageInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter an age between 10 and 60.'**
  String get ageInvalid;

  /// No description provided for @districtLabel.
  ///
  /// In en, this message translates to:
  /// **'District (optional)'**
  String get districtLabel;

  /// No description provided for @districtWhy.
  ///
  /// In en, this message translates to:
  /// **'Some vaccines (like JE) depend on your district.'**
  String get districtWhy;

  /// No description provided for @stateLabel.
  ///
  /// In en, this message translates to:
  /// **'State (optional)'**
  String get stateLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number (optional)'**
  String get phoneLabel;

  /// No description provided for @phoneWhy.
  ///
  /// In en, this message translates to:
  /// **'Only stored on this phone. Not needed to use the app.'**
  String get phoneWhy;

  /// No description provided for @onbHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical history (optional)'**
  String get onbHistoryTitle;

  /// No description provided for @onbHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'You can skip this. It helps you keep notes to show your clinician.'**
  String get onbHistoryBody;

  /// No description provided for @historyConditions.
  ///
  /// In en, this message translates to:
  /// **'Health conditions'**
  String get historyConditions;

  /// No description provided for @historyAllergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get historyAllergies;

  /// No description provided for @historyMedicines.
  ///
  /// In en, this message translates to:
  /// **'Medicines you take (as prescribed)'**
  String get historyMedicines;

  /// No description provided for @historyComplications.
  ///
  /// In en, this message translates to:
  /// **'Problems in earlier pregnancies'**
  String get historyComplications;

  /// No description provided for @gravidaLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of pregnancies including this one (optional)'**
  String get gravidaLabel;

  /// No description provided for @startJourney.
  ///
  /// In en, this message translates to:
  /// **'Start my care journey'**
  String get startJourney;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String greeting(String name);

  /// No description provided for @pregnancyJourney.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy journey'**
  String get pregnancyJourney;

  /// No description provided for @weekTrimester.
  ///
  /// In en, this message translates to:
  /// **'Week {week} • {trimester}'**
  String weekTrimester(int week, String trimester);

  /// No description provided for @trimester1.
  ///
  /// In en, this message translates to:
  /// **'1st trimester'**
  String get trimester1;

  /// No description provided for @trimester2.
  ///
  /// In en, this message translates to:
  /// **'2nd trimester'**
  String get trimester2;

  /// No description provided for @trimester3.
  ///
  /// In en, this message translates to:
  /// **'3rd trimester'**
  String get trimester3;

  /// No description provided for @gestationalAge.
  ///
  /// In en, this message translates to:
  /// **'{weeks}w {days}d pregnant'**
  String gestationalAge(int weeks, int days);

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date: {date}'**
  String dueDate(String date);

  /// No description provided for @eddSourceLmp.
  ///
  /// In en, this message translates to:
  /// **'Calculated from your LMP'**
  String get eddSourceLmp;

  /// No description provided for @eddSourceClinician.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by your clinician'**
  String get eddSourceClinician;

  /// No description provided for @nextVisit.
  ///
  /// In en, this message translates to:
  /// **'Next visit'**
  String get nextVisit;

  /// No description provided for @noVisitPlanned.
  ///
  /// In en, this message translates to:
  /// **'No visit planned yet'**
  String get noVisitPlanned;

  /// No description provided for @addVisitHint.
  ///
  /// In en, this message translates to:
  /// **'Add the date your clinic gave you'**
  String get addVisitHint;

  /// No description provided for @visitInDays.
  ///
  /// In en, this message translates to:
  /// **'{type} • {days, plural, =0{today} =1{tomorrow} other{in {days} days}}'**
  String visitInDays(String type, int days);

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @todayItems.
  ///
  /// In en, this message translates to:
  /// **'Hydration • Mood check • Rest'**
  String get todayItems;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get quickAccess;

  /// No description provided for @myHealth.
  ///
  /// In en, this message translates to:
  /// **'My health'**
  String get myHealth;

  /// No description provided for @baby.
  ///
  /// In en, this message translates to:
  /// **'Baby'**
  String get baby;

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersTitle;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @openWeek.
  ///
  /// In en, this message translates to:
  /// **'Read this week'**
  String get openWeek;

  /// No description provided for @weekTitle.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String weekTitle(int week);

  /// No description provided for @weekOf40.
  ///
  /// In en, this message translates to:
  /// **'Week {week} of 40'**
  String weekOf40(int week);

  /// No description provided for @stageEarly.
  ///
  /// In en, this message translates to:
  /// **'Early pregnancy'**
  String get stageEarly;

  /// No description provided for @stageMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle pregnancy'**
  String get stageMiddle;

  /// No description provided for @stageLate.
  ///
  /// In en, this message translates to:
  /// **'Late pregnancy'**
  String get stageLate;

  /// No description provided for @cardBaby.
  ///
  /// In en, this message translates to:
  /// **'Baby this week'**
  String get cardBaby;

  /// No description provided for @cardBody.
  ///
  /// In en, this message translates to:
  /// **'Your body'**
  String get cardBody;

  /// No description provided for @cardEat.
  ///
  /// In en, this message translates to:
  /// **'Eat well'**
  String get cardEat;

  /// No description provided for @cardAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get cardAppointments;

  /// No description provided for @cardHabit.
  ///
  /// In en, this message translates to:
  /// **'Healthy habit'**
  String get cardHabit;

  /// No description provided for @cardMovements.
  ///
  /// In en, this message translates to:
  /// **'Movements'**
  String get cardMovements;

  /// No description provided for @cardWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning signs'**
  String get cardWarning;

  /// No description provided for @cardReassurance.
  ///
  /// In en, this message translates to:
  /// **'A reassuring reminder'**
  String get cardReassurance;

  /// No description provided for @cardMyth.
  ///
  /// In en, this message translates to:
  /// **'Myth or fact?'**
  String get cardMyth;

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @pastDueBanner.
  ///
  /// In en, this message translates to:
  /// **'Past your due date — follow your hospital\'s plan.'**
  String get pastDueBanner;

  /// No description provided for @contactMaternityUnit.
  ///
  /// In en, this message translates to:
  /// **'Contact your maternity unit'**
  String get contactMaternityUnit;

  /// No description provided for @contactMaternityUnitBody.
  ///
  /// In en, this message translates to:
  /// **'You are more than 42 weeks pregnant by these dates. Please contact your maternity unit today.'**
  String get contactMaternityUnitBody;

  /// No description provided for @tipsForEveryWeek.
  ///
  /// In en, this message translates to:
  /// **'Helpful tips for every week'**
  String get tipsForEveryWeek;

  /// No description provided for @aboutWeeks.
  ///
  /// In en, this message translates to:
  /// **'How pregnancy weeks are counted'**
  String get aboutWeeks;

  /// No description provided for @showWarningSigns.
  ///
  /// In en, this message translates to:
  /// **'Show all warning signs'**
  String get showWarningSigns;

  /// No description provided for @warningListPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get warningListPregnancy;

  /// No description provided for @warningListPostnatal.
  ///
  /// In en, this message translates to:
  /// **'Mother after birth'**
  String get warningListPostnatal;

  /// No description provided for @warningListNewborn.
  ///
  /// In en, this message translates to:
  /// **'Baby / child'**
  String get warningListNewborn;

  /// No description provided for @callEmergency.
  ///
  /// In en, this message translates to:
  /// **'Call emergency {number}'**
  String callEmergency(String number);

  /// No description provided for @yourContacts.
  ///
  /// In en, this message translates to:
  /// **'Your emergency contacts'**
  String get yourContacts;

  /// No description provided for @addEmergencyContact.
  ///
  /// In en, this message translates to:
  /// **'Add emergency contact'**
  String get addEmergencyContact;

  /// No description provided for @contactLabel.
  ///
  /// In en, this message translates to:
  /// **'Name or relation'**
  String get contactLabel;

  /// No description provided for @contactPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get contactPhone;

  /// No description provided for @contactPrimary.
  ///
  /// In en, this message translates to:
  /// **'Main contact'**
  String get contactPrimary;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number.'**
  String get phoneInvalid;

  /// No description provided for @mentalHealthHelp.
  ///
  /// In en, this message translates to:
  /// **'If you have these thoughts or feel unable to cope, you are not alone. Talk to someone now.'**
  String get mentalHealthHelp;

  /// No description provided for @callHelpline.
  ///
  /// In en, this message translates to:
  /// **'Call helpline {number}'**
  String callHelpline(String number);

  /// No description provided for @movementAlert.
  ///
  /// In en, this message translates to:
  /// **'If movements are less than usual, stopped or changed, contact your maternity unit immediately. Do not wait until the next day.'**
  String get movementAlert;

  /// No description provided for @callFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the call. Please dial the number yourself.'**
  String get callFailed;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageSetting.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSetting;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @visitTypeAnc.
  ///
  /// In en, this message translates to:
  /// **'ANC appointment'**
  String get visitTypeAnc;

  /// No description provided for @visitTypePnc.
  ///
  /// In en, this message translates to:
  /// **'Postnatal check (PNC)'**
  String get visitTypePnc;

  /// No description provided for @visitTypeTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get visitTypeTest;

  /// No description provided for @visitTypeScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get visitTypeScan;

  /// No description provided for @visitTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other visit'**
  String get visitTypeOther;

  /// No description provided for @ageDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String ageDays(int count);

  /// No description provided for @ageWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String ageWeeks(int count);

  /// No description provided for @ageMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String ageMonths(int count);

  /// No description provided for @ageYearsMonths.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year} other{{years} years}} {months, plural, =0{} =1{1 month} other{{months} months}}'**
  String ageYearsMonths(int years, int months);

  /// No description provided for @childStageTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} • {age}'**
  String childStageTitle(String name, String age);

  /// No description provided for @correctedAge.
  ///
  /// In en, this message translates to:
  /// **'Corrected age: {age} (born early; used for growth and milestones)'**
  String correctedAge(String age);

  /// No description provided for @childJourney.
  ///
  /// In en, this message translates to:
  /// **'Child journey'**
  String get childJourney;

  /// No description provided for @journeyComplete.
  ///
  /// In en, this message translates to:
  /// **'3rd birthday reached — the care journey summary is ready.'**
  String get journeyComplete;

  /// No description provided for @mythLine.
  ///
  /// In en, this message translates to:
  /// **'Myth: {text}'**
  String mythLine(String text);

  /// No description provided for @factLine.
  ///
  /// In en, this message translates to:
  /// **'Fact: {text}'**
  String factLine(String text);

  /// No description provided for @channelCritical.
  ///
  /// In en, this message translates to:
  /// **'Urgent follow-ups'**
  String get channelCritical;

  /// No description provided for @channelCare.
  ///
  /// In en, this message translates to:
  /// **'Visits and vaccines'**
  String get channelCare;

  /// No description provided for @channelWellness.
  ///
  /// In en, this message translates to:
  /// **'Daily check-ins'**
  String get channelWellness;

  /// No description provided for @notifVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit tomorrow'**
  String get notifVisitTitle;

  /// No description provided for @notifVisitBody.
  ///
  /// In en, this message translates to:
  /// **'{visit} is tomorrow.'**
  String notifVisitBody(String visit);

  /// No description provided for @notifVaccineDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Vaccine due'**
  String get notifVaccineDueTitle;

  /// No description provided for @notifVaccineDueBody.
  ///
  /// In en, this message translates to:
  /// **'{vaccine} is due. Your vaccination card is the official record.'**
  String notifVaccineDueBody(String vaccine);

  /// No description provided for @notifVaccineOverdueTitle.
  ///
  /// In en, this message translates to:
  /// **'Vaccine overdue'**
  String get notifVaccineOverdueTitle;

  /// No description provided for @notifVaccineOverdueBody.
  ///
  /// In en, this message translates to:
  /// **'{vaccine} is overdue. Ask your health worker.'**
  String notifVaccineOverdueBody(String vaccine);

  /// No description provided for @notifWellnessTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in'**
  String get notifWellnessTitle;

  /// No description provided for @notifWellnessBody.
  ///
  /// In en, this message translates to:
  /// **'How are you today? Log water, mood and rest.'**
  String get notifWellnessBody;

  /// No description provided for @notifCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get notifCustomTitle;

  /// No description provided for @notifWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Follow-up on a warning sign'**
  String get notifWarningTitle;

  /// No description provided for @notifWarningBody.
  ///
  /// In en, this message translates to:
  /// **'You recorded a warning sign. If you have not been seen yet, go to the hospital or call now.'**
  String get notifWarningBody;

  /// No description provided for @notifDigestTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} more reminders today'**
  String notifDigestTitle(int count);

  /// No description provided for @permissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow reminders?'**
  String get permissionTitle;

  /// No description provided for @permissionBody.
  ///
  /// In en, this message translates to:
  /// **'9+3 Care can remind you about visits, vaccines and check-ins. Reminders are created on this phone only. You can change how many you get at any time.'**
  String get permissionBody;

  /// No description provided for @permissionAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get permissionAllow;

  /// No description provided for @permissionNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get permissionNotNow;

  /// No description provided for @notificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off. Reminders will not appear.'**
  String get notificationsOff;

  /// No description provided for @turnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// No description provided for @ancTitle.
  ///
  /// In en, this message translates to:
  /// **'Visits & checks'**
  String get ancTitle;

  /// No description provided for @ancSuggested.
  ///
  /// In en, this message translates to:
  /// **'Common check timings'**
  String get ancSuggested;

  /// No description provided for @ancSuggestedBody.
  ///
  /// In en, this message translates to:
  /// **'From your due date. Your clinic may use a different schedule based on your needs.'**
  String get ancSuggestedBody;

  /// No description provided for @ancWindow.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String ancWindow(String start, String end);

  /// No description provided for @ancAddToVisits.
  ///
  /// In en, this message translates to:
  /// **'Add to my visits'**
  String get ancAddToVisits;

  /// No description provided for @ancMyVisits.
  ///
  /// In en, this message translates to:
  /// **'My visits'**
  String get ancMyVisits;

  /// No description provided for @ancNoVisits.
  ///
  /// In en, this message translates to:
  /// **'No visits yet. Add the dates your clinic gives you.'**
  String get ancNoVisits;

  /// No description provided for @ancAddVisit.
  ///
  /// In en, this message translates to:
  /// **'Add visit'**
  String get ancAddVisit;

  /// No description provided for @ancEditVisit.
  ///
  /// In en, this message translates to:
  /// **'Edit visit'**
  String get ancEditVisit;

  /// No description provided for @ancVisitDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ancVisitDate;

  /// No description provided for @ancVisitType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ancVisitType;

  /// No description provided for @ancNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get ancNotes;

  /// No description provided for @ancMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get ancMarkDone;

  /// No description provided for @ancClinicianAdvice.
  ///
  /// In en, this message translates to:
  /// **'What your clinician advised (optional)'**
  String get ancClinicianAdvice;

  /// No description provided for @ancDone.
  ///
  /// In en, this message translates to:
  /// **'Done on {date}'**
  String ancDone(String date);

  /// No description provided for @ancUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get ancUpcoming;

  /// No description provided for @ancPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get ancPast;

  /// No description provided for @ancWindowPassed.
  ///
  /// In en, this message translates to:
  /// **'Window passed'**
  String get ancWindowPassed;

  /// No description provided for @ancWindowNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get ancWindowNow;

  /// No description provided for @ancWindowLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get ancWindowLater;

  /// No description provided for @remindersUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get remindersUpcoming;

  /// No description provided for @remindersNone.
  ///
  /// In en, this message translates to:
  /// **'No reminders planned.'**
  String get remindersNone;

  /// No description provided for @remindersAdd.
  ///
  /// In en, this message translates to:
  /// **'Add my own reminder'**
  String get remindersAdd;

  /// No description provided for @reminderNote.
  ///
  /// In en, this message translates to:
  /// **'What to remind you about'**
  String get reminderNote;

  /// No description provided for @reminderDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get reminderDateTime;

  /// No description provided for @reminderPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get reminderPriority;

  /// No description provided for @priorityCritical.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get priorityCritical;

  /// No description provided for @priorityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get priorityNormal;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// No description provided for @remindersMine.
  ///
  /// In en, this message translates to:
  /// **'My reminders'**
  String get remindersMine;

  /// No description provided for @remindersSettings.
  ///
  /// In en, this message translates to:
  /// **'How many reminders'**
  String get remindersSettings;

  /// No description provided for @wellnessRemindersToggle.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in reminders'**
  String get wellnessRemindersToggle;

  /// No description provided for @dailyCapLabel.
  ///
  /// In en, this message translates to:
  /// **'At most {count} reminders a day (others are combined)'**
  String dailyCapLabel(int count);

  /// No description provided for @quietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get quietHours;

  /// No description provided for @quietHoursValue.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String quietHoursValue(String start, String end);

  /// No description provided for @quietHoursHelp.
  ///
  /// In en, this message translates to:
  /// **'No reminders appear during quiet hours. They wait until the morning.'**
  String get quietHoursHelp;

  /// No description provided for @remindersConsentOff.
  ///
  /// In en, this message translates to:
  /// **'You have not allowed reminders. You can allow them in the Privacy centre.'**
  String get remindersConsentOff;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navJourney.
  ///
  /// In en, this message translates to:
  /// **'Journey'**
  String get navJourney;

  /// No description provided for @navLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get navLog;

  /// No description provided for @navBaby.
  ///
  /// In en, this message translates to:
  /// **'Baby'**
  String get navBaby;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @wordmarkPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get wordmarkPregnancy;

  /// No description provided for @welcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'Healthy mother. Happy baby.\nA healthier tomorrow.'**
  String get welcomeTagline;

  /// No description provided for @welcomeJourney.
  ///
  /// In en, this message translates to:
  /// **'From 9 months of pregnancy to 3 years of your child\'s growth'**
  String get welcomeJourney;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A healthy journey together'**
  String get homeSubtitle;

  /// No description provided for @trimesterInBrackets.
  ///
  /// In en, this message translates to:
  /// **'({trimester})'**
  String trimesterInBrackets(String trimester);

  /// No description provided for @seeBabyGrowth.
  ///
  /// In en, this message translates to:
  /// **'See baby growth'**
  String get seeBabyGrowth;

  /// No description provided for @weekProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy progress: week {week} of 40'**
  String weekProgressLabel(int week);

  /// No description provided for @careOverview.
  ///
  /// In en, this message translates to:
  /// **'Your care overview'**
  String get careOverview;

  /// No description provided for @tileLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Log BP & weight'**
  String get tileLogTitle;

  /// No description provided for @tileLogBody.
  ///
  /// In en, this message translates to:
  /// **'Track your health'**
  String get tileLogBody;

  /// No description provided for @tileNutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition & diet'**
  String get tileNutritionTitle;

  /// No description provided for @tileNutritionBody.
  ///
  /// In en, this message translates to:
  /// **'Eat well this week'**
  String get tileNutritionBody;

  /// No description provided for @tileCarePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Care plan'**
  String get tileCarePlanTitle;

  /// No description provided for @tileCarePlanBody.
  ///
  /// In en, this message translates to:
  /// **'Visits & checks'**
  String get tileCarePlanBody;

  /// No description provided for @tileBabyTitle.
  ///
  /// In en, this message translates to:
  /// **'Know your baby'**
  String get tileBabyTitle;

  /// No description provided for @tileBabyBody.
  ///
  /// In en, this message translates to:
  /// **'Growth & milestones'**
  String get tileBabyBody;

  /// No description provided for @visitDateLine.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String visitDateLine(String date);

  /// No description provided for @inDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{today} =1{tomorrow} other{in {days} days}}'**
  String inDays(int days);

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @dailyTip.
  ///
  /// In en, this message translates to:
  /// **'Your daily tip'**
  String get dailyTip;

  /// No description provided for @todayCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Today\'s check-in'**
  String get todayCheckIn;

  /// No description provided for @quickBabyDevelopment.
  ///
  /// In en, this message translates to:
  /// **'Baby development'**
  String get quickBabyDevelopment;

  /// No description provided for @quickNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition guide'**
  String get quickNutrition;

  /// No description provided for @quickVaccines.
  ///
  /// In en, this message translates to:
  /// **'Vaccination schedule'**
  String get quickVaccines;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @getHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get getHelp;

  /// No description provided for @supportNotDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'Support • not diagnosis'**
  String get supportNotDiagnosis;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileTitle;

  /// No description provided for @momToBe.
  ///
  /// In en, this message translates to:
  /// **'Mom-to-be'**
  String get momToBe;

  /// No description provided for @statWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get statWeeks;

  /// No description provided for @statWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get statWeight;

  /// No description provided for @statDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'Days to go'**
  String get statDaysToGo;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'{kg} kg'**
  String weightKg(String kg);

  /// No description provided for @healthBackground.
  ///
  /// In en, this message translates to:
  /// **'Health background (as reported)'**
  String get healthBackground;

  /// No description provided for @nothingRecorded.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded'**
  String get nothingRecorded;

  /// No description provided for @careTeam.
  ///
  /// In en, this message translates to:
  /// **'My care team'**
  String get careTeam;

  /// No description provided for @careTeamEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add the people you would call in an emergency.'**
  String get careTeamEmpty;

  /// No description provided for @moreSection.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreSection;

  /// No description provided for @journeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey'**
  String get journeyTitle;

  /// No description provided for @journeySubtitle.
  ///
  /// In en, this message translates to:
  /// **'The app changes its guidance as your family moves through life stages.'**
  String get journeySubtitle;

  /// No description provided for @journeyPregnancyBody.
  ///
  /// In en, this message translates to:
  /// **'Week-by-week & trimester'**
  String get journeyPregnancyBody;

  /// No description provided for @journeyBirthBody.
  ///
  /// In en, this message translates to:
  /// **'Birth details & transition'**
  String get journeyBirthBody;

  /// No description provided for @journeyInfantBody.
  ///
  /// In en, this message translates to:
  /// **'Vaccines, feeding, growth'**
  String get journeyInfantBody;

  /// No description provided for @journeyToddlerBody.
  ///
  /// In en, this message translates to:
  /// **'Milestones, safety, routine'**
  String get journeyToddlerBody;

  /// No description provided for @youAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get youAreHere;

  /// No description provided for @weekByWeek.
  ///
  /// In en, this message translates to:
  /// **'Week by week'**
  String get weekByWeek;

  /// No description provided for @carePlanBody.
  ///
  /// In en, this message translates to:
  /// **'Visit calendar and reminders'**
  String get carePlanBody;

  /// No description provided for @logTitle.
  ///
  /// In en, this message translates to:
  /// **'How are you today?'**
  String get logTitle;

  /// No description provided for @logSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your daily health and wellness'**
  String get logSubtitle;

  /// No description provided for @bpAndWeight.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure & weight'**
  String get bpAndWeight;

  /// No description provided for @bpLabel.
  ///
  /// In en, this message translates to:
  /// **'BP'**
  String get bpLabel;

  /// No description provided for @bpUnit.
  ///
  /// In en, this message translates to:
  /// **'mmHg'**
  String get bpUnit;

  /// No description provided for @bpValue.
  ///
  /// In en, this message translates to:
  /// **'{systolic}/{diastolic}'**
  String bpValue(int systolic, int diastolic);

  /// No description provided for @weightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightLabel;

  /// No description provided for @systolicLabel.
  ///
  /// In en, this message translates to:
  /// **'Upper number (systolic)'**
  String get systolicLabel;

  /// No description provided for @diastolicLabel.
  ///
  /// In en, this message translates to:
  /// **'Lower number (diastolic)'**
  String get diastolicLabel;

  /// No description provided for @weightKgLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight in kg'**
  String get weightKgLabel;

  /// No description provided for @tapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap to add'**
  String get tapToAdd;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please check this number.'**
  String get invalidNumber;

  /// No description provided for @anySymptoms.
  ///
  /// In en, this message translates to:
  /// **'Any symptoms?'**
  String get anySymptoms;

  /// No description provided for @urgentSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Urgent signs…'**
  String get urgentSymptoms;

  /// No description provided for @moodEnergy.
  ///
  /// In en, this message translates to:
  /// **'Mood & energy'**
  String get moodEnergy;

  /// No description provided for @moodHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get moodHappy;

  /// No description provided for @moodCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get moodCalm;

  /// No description provided for @moodTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get moodTired;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodSad;

  /// No description provided for @sleepLabel.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get sleepLabel;

  /// No description provided for @sleepHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String sleepHours(int hours);

  /// No description provided for @waterLabel.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get waterLabel;

  /// No description provided for @waterGlasses.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No glasses yet} =1{1 glass} other{{count} glasses}}'**
  String waterGlasses(int count);

  /// No description provided for @glassNumber.
  ///
  /// In en, this message translates to:
  /// **'Glass {number}'**
  String glassNumber(int number);

  /// No description provided for @saveLog.
  ///
  /// In en, this message translates to:
  /// **'Save today\'s log'**
  String get saveLog;

  /// No description provided for @logSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. Thank you for checking in.'**
  String get logSaved;

  /// No description provided for @logEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add at least one entry to save.'**
  String get logEmpty;

  /// No description provided for @bpContactClinicTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact your clinic today'**
  String get bpContactClinicTitle;

  /// No description provided for @lastReading.
  ///
  /// In en, this message translates to:
  /// **'Last: {value} · {date}'**
  String lastReading(String value, String date);

  /// No description provided for @babyTitle.
  ///
  /// In en, this message translates to:
  /// **'Know your baby'**
  String get babyTitle;

  /// No description provided for @afterBirth.
  ///
  /// In en, this message translates to:
  /// **'After birth'**
  String get afterBirth;

  /// No description provided for @vaccineSchedule.
  ///
  /// In en, this message translates to:
  /// **'Vaccination schedule'**
  String get vaccineSchedule;

  /// No description provided for @vaccineTrackerNote.
  ///
  /// In en, this message translates to:
  /// **'A personal tracker. Your MCP / vaccination card is the official record.'**
  String get vaccineTrackerNote;

  /// No description provided for @inPregnancy.
  ///
  /// In en, this message translates to:
  /// **'In pregnancy'**
  String get inPregnancy;

  /// No description provided for @atBirth.
  ///
  /// In en, this message translates to:
  /// **'At birth'**
  String get atBirth;

  /// No description provided for @growthAfterBirth.
  ///
  /// In en, this message translates to:
  /// **'Growth and milestone tracking starts after your baby is born.'**
  String get growthAfterBirth;

  /// No description provided for @endemicNote.
  ///
  /// In en, this message translates to:
  /// **'Only in some districts'**
  String get endemicNote;

  /// No description provided for @weekShort.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekShort;

  /// No description provided for @careProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your care profile'**
  String get careProfileTitle;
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
