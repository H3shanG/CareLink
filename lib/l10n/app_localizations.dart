import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_si.dart';
import 'app_localizations_ta.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('si'),
    Locale('ta'),
  ];

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @receiveNotifications.
  ///
  /// In en, this message translates to:
  /// **'Receive app notifications'**
  String get receiveNotifications;

  /// No description provided for @privacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get privacySecurity;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @aboutCareLink.
  ///
  /// In en, this message translates to:
  /// **'About CareLink'**
  String get aboutCareLink;

  /// No description provided for @privacyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your privacy and account security are important to us.\n\n• Keep your login credentials private.\n\n• Use a strong password for your account.\n\n• Always log out when using a shared device.\n\n• Be careful when sharing personal information.'**
  String get privacyMessage;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @careLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'CareLink connects people with caregivers and essential care services, making care more accessible, convenient and reliable.'**
  String get careLinkDescription;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get appVersion;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Healthier People\nStronger Families'**
  String get splashTagline;

  /// No description provided for @splashDescription.
  ///
  /// In en, this message translates to:
  /// **'A unified platform for adult patient care & baby/childcare services.'**
  String get splashDescription;

  /// No description provided for @onboardingCareTitle.
  ///
  /// In en, this message translates to:
  /// **'All the care you need\nin one place'**
  String get onboardingCareTitle;

  /// No description provided for @onboardingCareDescription.
  ///
  /// In en, this message translates to:
  /// **'Find trusted people, services and resources for you and your family.'**
  String get onboardingCareDescription;

  /// No description provided for @onboardingProvidersTitle.
  ///
  /// In en, this message translates to:
  /// **'Trusted care providers'**
  String get onboardingProvidersTitle;

  /// No description provided for @onboardingProvidersDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect with caregivers, nurses, pharmacies and health services near you.'**
  String get onboardingProvidersDescription;

  /// No description provided for @onboardingFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'Care for the whole family'**
  String get onboardingFamilyTitle;

  /// No description provided for @onboardingFamilyDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage adult care and child health services from one simple place.'**
  String get onboardingFamilyDescription;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @journeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Care Journey'**
  String get journeyTitle;

  /// No description provided for @journeyDescription.
  ///
  /// In en, this message translates to:
  /// **'Select the service area you want to use.\nYou can switch anytime.'**
  String get journeyDescription;

  /// No description provided for @adultCare.
  ///
  /// In en, this message translates to:
  /// **'Adult / Patient Care'**
  String get adultCare;

  /// No description provided for @adultCareDescription.
  ///
  /// In en, this message translates to:
  /// **'Blood donation, caregivers, medicine, transport, equipment and more.'**
  String get adultCareDescription;

  /// No description provided for @childCare.
  ///
  /// In en, this message translates to:
  /// **'Baby / Child Care'**
  String get childCare;

  /// No description provided for @childCareDescription.
  ///
  /// In en, this message translates to:
  /// **'Childcare, pediatric services, medicine, equipment and more.'**
  String get childCareDescription;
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
      <String>['en', 'si', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'si':
      return AppLocalizationsSi();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
