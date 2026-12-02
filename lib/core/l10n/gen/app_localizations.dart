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
