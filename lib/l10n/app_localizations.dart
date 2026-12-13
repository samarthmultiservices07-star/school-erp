import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'School & College ERP'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @mobileHint.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobileHint;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordHint;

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

  /// No description provided for @errorMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter mobile number'**
  String get errorMobile;

  /// No description provided for @errorPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8+ characters'**
  String get errorPassword;

  /// No description provided for @students.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// No description provided for @newStudent.
  ///
  /// In en, this message translates to:
  /// **'New Student'**
  String get newStudent;

  /// No description provided for @institutions.
  ///
  /// In en, this message translates to:
  /// **'Institution Setup'**
  String get institutions;

  /// No description provided for @newInstitution.
  ///
  /// In en, this message translates to:
  /// **'New Institution'**
  String get newInstitution;

  /// No description provided for @consents.
  ///
  /// In en, this message translates to:
  /// **'Parental Consent'**
  String get consents;

  /// No description provided for @admissions.
  ///
  /// In en, this message translates to:
  /// **'Inquiry & Admission'**
  String get admissions;

  /// No description provided for @newAdmission.
  ///
  /// In en, this message translates to:
  /// **'New Admission'**
  String get newAdmission;

  /// No description provided for @attendance.
  ///
  /// In en, this message translates to:
  /// **'Student Attendance'**
  String get attendance;

  /// No description provided for @exams.
  ///
  /// In en, this message translates to:
  /// **'Exams & Results'**
  String get exams;

  /// No description provided for @newExam.
  ///
  /// In en, this message translates to:
  /// **'New Exam'**
  String get newExam;

  /// No description provided for @fees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get fees;

  /// No description provided for @newReceipt.
  ///
  /// In en, this message translates to:
  /// **'New Receipt'**
  String get newReceipt;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard & Reports'**
  String get dashboard;

  /// No description provided for @newReport.
  ///
  /// In en, this message translates to:
  /// **'New Report'**
  String get newReport;

  /// No description provided for @scholarships.
  ///
  /// In en, this message translates to:
  /// **'Scholarship'**
  String get scholarships;

  /// No description provided for @accounting.
  ///
  /// In en, this message translates to:
  /// **'Accounting'**
  String get accounting;

  /// No description provided for @staff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staff;

  /// No description provided for @notices.
  ///
  /// In en, this message translates to:
  /// **'Notices'**
  String get notices;

  /// No description provided for @portal.
  ///
  /// In en, this message translates to:
  /// **'Portal'**
  String get portal;

  /// No description provided for @courses.
  ///
  /// In en, this message translates to:
  /// **'Courses, Semesters & Credits'**
  String get courses;

  /// No description provided for @internalAtkt.
  ///
  /// In en, this message translates to:
  /// **'Internal Marks & ATKT'**
  String get internalAtkt;

  /// No description provided for @placement.
  ///
  /// In en, this message translates to:
  /// **'Placement & Alumni'**
  String get placement;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transport;

  /// No description provided for @hostel.
  ///
  /// In en, this message translates to:
  /// **'Hostel'**
  String get hostel;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store & Inventory'**
  String get store;

  /// No description provided for @homework.
  ///
  /// In en, this message translates to:
  /// **'Homework & Study Material'**
  String get homework;

  /// No description provided for @timetable.
  ///
  /// In en, this message translates to:
  /// **'Timetable'**
  String get timetable;

  /// No description provided for @promotionTc.
  ///
  /// In en, this message translates to:
  /// **'Promotion, TC & Certificates'**
  String get promotionTc;

  /// No description provided for @subjects.
  ///
  /// In en, this message translates to:
  /// **'Subjects & Syllabus'**
  String get subjects;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noData;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @saveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved successfully'**
  String get saveSuccess;

  /// No description provided for @saveError.
  ///
  /// In en, this message translates to:
  /// **'Save failed'**
  String get saveError;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
