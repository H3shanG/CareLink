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

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @signInDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue to CareLink'**
  String get signInDescription;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterEmail;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get emailRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get invalidEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPassword;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get passwordRequired;

  /// No description provided for @passwordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 6 characters'**
  String get passwordLength;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @joinCareLink.
  ///
  /// In en, this message translates to:
  /// **'Join CareLink today'**
  String get joinCareLink;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterFullName;

  /// No description provided for @fullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get fullNameRequired;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @enterPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterPhone;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get phoneRequired;

  /// No description provided for @invalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get invalidPhone;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPassword;

  /// No description provided for @newPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get newPasswordRequired;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @reenterPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reenterPassword;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @alreadyAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyAccount;

  /// No description provided for @resetDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a link to reset your password.'**
  String get resetDescription;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @rememberPassword.
  ///
  /// In en, this message translates to:
  /// **'Remember your password?'**
  String get rememberPassword;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Reset link sent. Please check your email.'**
  String get resetLinkSent;

  /// No description provided for @roleTitle.
  ///
  /// In en, this message translates to:
  /// **'How will you use CareLink?'**
  String get roleTitle;

  /// No description provided for @roleDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose your role to personalize your experience.'**
  String get roleDescription;

  /// No description provided for @careSeeker.
  ///
  /// In en, this message translates to:
  /// **'Care Seeker'**
  String get careSeeker;

  /// No description provided for @careSeekerDescription.
  ///
  /// In en, this message translates to:
  /// **'Looking for care for myself or my family.'**
  String get careSeekerDescription;

  /// No description provided for @caregiverNurse.
  ///
  /// In en, this message translates to:
  /// **'Caregiver / Nurse'**
  String get caregiverNurse;

  /// No description provided for @caregiverDescription.
  ///
  /// In en, this message translates to:
  /// **'Offering care services to others.'**
  String get caregiverDescription;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get authInvalidEmail;

  /// No description provided for @authIncorrectCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password'**
  String get authIncorrectCredentials;

  /// No description provided for @authDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled'**
  String get authDisabled;

  /// No description provided for @authTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later'**
  String get authTooManyAttempts;

  /// No description provided for @authNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get authNoInternet;

  /// No description provided for @authEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for this email'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak'**
  String get authWeakPassword;

  /// No description provided for @authGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again'**
  String get authGenericError;

  /// No description provided for @homeAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult'**
  String get homeAdult;

  /// No description provided for @homeChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get homeChild;

  /// No description provided for @homeLocation.
  ///
  /// In en, this message translates to:
  /// **'Colombo, Sri Lanka'**
  String get homeLocation;

  /// No description provided for @homeSearch.
  ///
  /// In en, this message translates to:
  /// **'Search services, providers...'**
  String get homeSearch;

  /// No description provided for @homeBlood.
  ///
  /// In en, this message translates to:
  /// **'Blood Donation'**
  String get homeBlood;

  /// No description provided for @homeCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Caregiver Booking'**
  String get homeCaregiver;

  /// No description provided for @homePharmacy.
  ///
  /// In en, this message translates to:
  /// **'Medicine & Pharmacy'**
  String get homePharmacy;

  /// No description provided for @homeEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency Transport'**
  String get homeEmergency;

  /// No description provided for @homeEquipment.
  ///
  /// In en, this message translates to:
  /// **'Medical Equipment'**
  String get homeEquipment;

  /// No description provided for @homeOrgan.
  ///
  /// In en, this message translates to:
  /// **'Organ Donor Registry'**
  String get homeOrgan;

  /// No description provided for @homeAdultServices.
  ///
  /// In en, this message translates to:
  /// **'Adult Care Services'**
  String get homeAdultServices;

  /// No description provided for @homeUrgent.
  ///
  /// In en, this message translates to:
  /// **'Need urgent help?'**
  String get homeUrgent;

  /// No description provided for @homeHere.
  ///
  /// In en, this message translates to:
  /// **'We\'re here for you.'**
  String get homeHere;

  /// No description provided for @homeRequestNow.
  ///
  /// In en, this message translates to:
  /// **'Request Now'**
  String get homeRequestNow;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get homeSeeAll;

  /// No description provided for @homeNav.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNav;

  /// No description provided for @homeRequests.
  ///
  /// In en, this message translates to:
  /// **'My Requests'**
  String get homeRequests;

  /// No description provided for @homeMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get homeMessages;

  /// No description provided for @homeProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get homeProfile;

  /// No description provided for @homeAllAdult.
  ///
  /// In en, this message translates to:
  /// **'All Adult Care Services'**
  String get homeAllAdult;

  /// No description provided for @homeComingSoon.
  ///
  /// In en, this message translates to:
  /// **'{service} is coming soon'**
  String homeComingSoon(String service);

  /// No description provided for @homeSickChild.
  ///
  /// In en, this message translates to:
  /// **'Sick Child Care'**
  String get homeSickChild;

  /// No description provided for @homeBabyRecord.
  ///
  /// In en, this message translates to:
  /// **'Baby Health Record'**
  String get homeBabyRecord;

  /// No description provided for @homePediatricMedicine.
  ///
  /// In en, this message translates to:
  /// **'Pediatric Medicine'**
  String get homePediatricMedicine;

  /// No description provided for @homeBabyEquipment.
  ///
  /// In en, this message translates to:
  /// **'Baby Equipment Rental'**
  String get homeBabyEquipment;

  /// No description provided for @homePediatrician.
  ///
  /// In en, this message translates to:
  /// **'Pediatrician Locator'**
  String get homePediatrician;

  /// No description provided for @homeHappyChild.
  ///
  /// In en, this message translates to:
  /// **'Happy & Healthy Childhood'**
  String get homeHappyChild;

  /// No description provided for @homeTrustedCare.
  ///
  /// In en, this message translates to:
  /// **'Trusted care for your little ones.'**
  String get homeTrustedCare;

  /// No description provided for @homeChildServices.
  ///
  /// In en, this message translates to:
  /// **'Child Care Services'**
  String get homeChildServices;

  /// No description provided for @profileBatch1.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get profileBatch1;

  /// No description provided for @profileBatch2.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get profileBatch2;

  /// No description provided for @profileBatch3.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get profileBatch3;

  /// No description provided for @profileBatch4.
  ///
  /// In en, this message translates to:
  /// **'My Health Records'**
  String get profileBatch4;

  /// No description provided for @profileBatch5.
  ///
  /// In en, this message translates to:
  /// **'Saved Providers'**
  String get profileBatch5;

  /// No description provided for @profileBatch6.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileBatch6;

  /// No description provided for @profileBatch8.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get profileBatch8;

  /// No description provided for @profileBatch9.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get profileBatch9;

  /// No description provided for @profileBatch10.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profileBatch10;

  /// No description provided for @profileBatch11.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout from CareLink?'**
  String get profileBatch11;

  /// No description provided for @profileBatch12.
  ///
  /// In en, this message translates to:
  /// **'Logout failed. Please try again.'**
  String get profileBatch12;

  /// No description provided for @profileBatch13.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get profileBatch13;

  /// No description provided for @profileBatch14.
  ///
  /// In en, this message translates to:
  /// **'Please complete all fields'**
  String get profileBatch14;

  /// No description provided for @profileBatch15.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileBatch15;

  /// No description provided for @profileBatch17.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get profileBatch17;

  /// No description provided for @profileBatch19.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get profileBatch19;

  /// No description provided for @profileBatch20.
  ///
  /// In en, this message translates to:
  /// **'Unable to load health records.'**
  String get profileBatch20;

  /// No description provided for @profileBatch21.
  ///
  /// In en, this message translates to:
  /// **'No health records saved yet.'**
  String get profileBatch21;

  /// No description provided for @profileBatch22.
  ///
  /// In en, this message translates to:
  /// **'Add a baby health record from the Baby Health Record section.'**
  String get profileBatch22;

  /// No description provided for @profileBatch23.
  ///
  /// In en, this message translates to:
  /// **'Baby'**
  String get profileBatch23;

  /// No description provided for @profileBatch24.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get profileBatch24;

  /// No description provided for @profileBatch25.
  ///
  /// In en, this message translates to:
  /// **'Blood Group'**
  String get profileBatch25;

  /// No description provided for @profileBatch26.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get profileBatch26;

  /// No description provided for @profileBatch27.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get profileBatch27;

  /// No description provided for @profileBatch28.
  ///
  /// In en, this message translates to:
  /// **'Recorded At'**
  String get profileBatch28;

  /// No description provided for @profileBatch29.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get profileBatch29;

  /// No description provided for @profileBatch30.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view saved providers.'**
  String get profileBatch30;

  /// No description provided for @profileBatch31.
  ///
  /// In en, this message translates to:
  /// **'Could not load saved providers.'**
  String get profileBatch31;

  /// No description provided for @profileBatch32.
  ///
  /// In en, this message translates to:
  /// **'No saved providers yet'**
  String get profileBatch32;

  /// No description provided for @profileBatch33.
  ///
  /// In en, this message translates to:
  /// **'Save your favourite caregivers to see them here.'**
  String get profileBatch33;

  /// No description provided for @profileBatch34.
  ///
  /// In en, this message translates to:
  /// **'Loading provider...'**
  String get profileBatch34;

  /// No description provided for @profileBatch35.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved providers'**
  String get profileBatch35;

  /// No description provided for @profileBatch36.
  ///
  /// In en, this message translates to:
  /// **'Provider removed from saved list.'**
  String get profileBatch36;

  /// No description provided for @profileBatch37.
  ///
  /// In en, this message translates to:
  /// **'Could not save the setting'**
  String get profileBatch37;

  /// No description provided for @profileBatch38.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get profileBatch38;

  /// No description provided for @profileBatch39.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get profileBatch39;

  /// No description provided for @profileBatch40.
  ///
  /// In en, this message translates to:
  /// **'Unable to update notification.'**
  String get profileBatch40;

  /// No description provided for @profileBatch41.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read.'**
  String get profileBatch41;

  /// No description provided for @profileBatch42.
  ///
  /// In en, this message translates to:
  /// **'Unable to update notifications.'**
  String get profileBatch42;

  /// No description provided for @profileBatch43.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get profileBatch43;

  /// No description provided for @profileBatch44.
  ///
  /// In en, this message translates to:
  /// **'Unable to load notifications.'**
  String get profileBatch44;

  /// No description provided for @profileBatch45.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get profileBatch45;

  /// No description provided for @profileBatch46.
  ///
  /// In en, this message translates to:
  /// **'Your notifications will appear here.'**
  String get profileBatch46;

  /// No description provided for @profileBatch47.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get profileBatch47;

  /// No description provided for @profileBatch48.
  ///
  /// In en, this message translates to:
  /// **'Message sent. Thank you!'**
  String get profileBatch48;

  /// No description provided for @profileBatch49.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get profileBatch49;

  /// No description provided for @profileBatch50.
  ///
  /// In en, this message translates to:
  /// **'Find answers to common questions about CareLink.'**
  String get profileBatch50;

  /// No description provided for @profileBatch51.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get profileBatch51;

  /// No description provided for @profileBatch52.
  ///
  /// In en, this message translates to:
  /// **'How do I book a caregiver?'**
  String get profileBatch52;

  /// No description provided for @profileBatch53.
  ///
  /// In en, this message translates to:
  /// **'Open Caregiver / Nurse Booking, select a caregiver, and follow the booking steps.'**
  String get profileBatch53;

  /// No description provided for @profileBatch54.
  ///
  /// In en, this message translates to:
  /// **'Where can I see my bookings?'**
  String get profileBatch54;

  /// No description provided for @profileBatch55.
  ///
  /// In en, this message translates to:
  /// **'Open Profile and select My Bookings to view your bookings.'**
  String get profileBatch55;

  /// No description provided for @profileBatch56.
  ///
  /// In en, this message translates to:
  /// **'How do I save a caregiver?'**
  String get profileBatch56;

  /// No description provided for @profileBatch57.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon beside a caregiver. You can find saved caregivers under Profile → Saved Providers.'**
  String get profileBatch57;

  /// No description provided for @profileBatch58.
  ///
  /// In en, this message translates to:
  /// **'Where can I view my health records?'**
  String get profileBatch58;

  /// No description provided for @profileBatch59.
  ///
  /// In en, this message translates to:
  /// **'Open Profile and select My Health Records.'**
  String get profileBatch59;

  /// No description provided for @profileBatch60.
  ///
  /// In en, this message translates to:
  /// **'How do I change my profile details?'**
  String get profileBatch60;

  /// No description provided for @profileBatch61.
  ///
  /// In en, this message translates to:
  /// **'Open Profile → My Profile, update your details, and tap Save Changes.'**
  String get profileBatch61;

  /// No description provided for @profileBatch62.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get profileBatch62;

  /// No description provided for @profileBatch63.
  ///
  /// In en, this message translates to:
  /// **'Send us a message'**
  String get profileBatch63;

  /// No description provided for @profileBatch64.
  ///
  /// In en, this message translates to:
  /// **'Tell us about a problem or a question.'**
  String get profileBatch64;

  /// No description provided for @profileBatch66.
  ///
  /// In en, this message translates to:
  /// **'CareLink helps users access care services and manage their care-related information.'**
  String get profileBatch66;

  /// No description provided for @profileBatch67.
  ///
  /// In en, this message translates to:
  /// **'Please enter a subject and a message'**
  String get profileBatch67;

  /// No description provided for @profileBatch68.
  ///
  /// In en, this message translates to:
  /// **'Could not send the message. Please try again.'**
  String get profileBatch68;

  /// No description provided for @profileBatch69.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get profileBatch69;

  /// No description provided for @profileBatch70.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get profileBatch70;

  /// No description provided for @profileBatch71.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get profileBatch71;

  /// No description provided for @profileBatch72.
  ///
  /// In en, this message translates to:
  /// **'Could not load profile'**
  String get profileBatch72;

  /// No description provided for @profileBatch73.
  ///
  /// In en, this message translates to:
  /// **'Could not update profile'**
  String get profileBatch73;

  /// No description provided for @profileBatch74.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get profileBatch74;

  /// No description provided for @profileBatch75.
  ///
  /// In en, this message translates to:
  /// **'per hour'**
  String get profileBatch75;

  /// No description provided for @profileBatch76.
  ///
  /// In en, this message translates to:
  /// **'Booking Request Submitted'**
  String get profileBatch76;

  /// No description provided for @profileBatch77.
  ///
  /// In en, this message translates to:
  /// **'Booking Cancelled'**
  String get profileBatch77;

  /// No description provided for @bookingBatch1.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingBatch1;

  /// No description provided for @bookingBatch2.
  ///
  /// In en, this message translates to:
  /// **'Booking Cancelled'**
  String get bookingBatch2;

  /// No description provided for @bookingBatch3.
  ///
  /// In en, this message translates to:
  /// **'Booking Confirmed'**
  String get bookingBatch3;

  /// No description provided for @bookingBatch4.
  ///
  /// In en, this message translates to:
  /// **'Booking Pending'**
  String get bookingBatch4;

  /// No description provided for @bookingBatch5.
  ///
  /// In en, this message translates to:
  /// **'This booking has been cancelled.'**
  String get bookingBatch5;

  /// No description provided for @bookingBatch6.
  ///
  /// In en, this message translates to:
  /// **'Your caregiver booking has been confirmed.'**
  String get bookingBatch6;

  /// No description provided for @bookingBatch7.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation.'**
  String get bookingBatch7;

  /// No description provided for @bookingBatch8.
  ///
  /// In en, this message translates to:
  /// **'Booking ID'**
  String get bookingBatch8;

  /// No description provided for @bookingBatch9.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get bookingBatch9;

  /// No description provided for @bookingBatch10.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get bookingBatch10;

  /// No description provided for @bookingBatch11.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get bookingBatch11;

  /// No description provided for @bookingBatch12.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get bookingBatch12;

  /// No description provided for @bookingBatch13.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get bookingBatch13;

  /// No description provided for @bookingBatch14.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get bookingBatch14;

  /// No description provided for @bookingBatch15.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get bookingBatch15;

  /// No description provided for @bookingBatch16.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking'**
  String get bookingBatch16;

  /// No description provided for @bookingBatch17.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking?'**
  String get bookingBatch17;

  /// No description provided for @bookingBatch18.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this booking?'**
  String get bookingBatch18;

  /// No description provided for @bookingBatch19.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get bookingBatch19;

  /// No description provided for @bookingBatch20.
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel'**
  String get bookingBatch20;

  /// No description provided for @bookingBatch21.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled'**
  String get bookingBatch21;

  /// No description provided for @bookingBatch22.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel the booking. Please try again'**
  String get bookingBatch22;

  /// No description provided for @bookingBatch23.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled successfully.'**
  String get bookingBatch23;

  /// No description provided for @bookingBatch24.
  ///
  /// In en, this message translates to:
  /// **'Unable to cancel booking.'**
  String get bookingBatch24;

  /// No description provided for @bookingBatch25.
  ///
  /// In en, this message translates to:
  /// **'Date unavailable'**
  String get bookingBatch25;

  /// No description provided for @bookingBatch26.
  ///
  /// In en, this message translates to:
  /// **'Time unavailable'**
  String get bookingBatch26;

  /// No description provided for @bookingBatch27.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get bookingBatch27;

  /// No description provided for @bookingBatch28.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view your bookings.'**
  String get bookingBatch28;

  /// No description provided for @bookingBatch29.
  ///
  /// In en, this message translates to:
  /// **'Could not load your bookings.'**
  String get bookingBatch29;

  /// No description provided for @bookingBatch30.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet'**
  String get bookingBatch30;

  /// No description provided for @bookingBatch31.
  ///
  /// In en, this message translates to:
  /// **'Your bookings will appear here.'**
  String get bookingBatch31;

  /// No description provided for @bookingBatch32.
  ///
  /// In en, this message translates to:
  /// **'Care Service'**
  String get bookingBatch32;

  /// No description provided for @bookingBatch33.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get bookingBatch33;

  /// No description provided for @bookingBatch34.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get bookingBatch34;

  /// No description provided for @bookingBatch35.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get bookingBatch35;

  /// No description provided for @bookingBatch36.
  ///
  /// In en, this message translates to:
  /// **'End time'**
  String get bookingBatch36;

  /// No description provided for @bookingBatch37.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get bookingBatch37;

  /// No description provided for @bookingBatch38.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get bookingBatch38;

  /// No description provided for @bookingBatch39.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get bookingBatch39;

  /// No description provided for @bookingBatch40.
  ///
  /// In en, this message translates to:
  /// **'Book Caregiver'**
  String get bookingBatch40;

  /// No description provided for @bookingBatch41.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get bookingBatch41;

  /// No description provided for @bookingBatch42.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get bookingBatch42;

  /// No description provided for @bookingBatch43.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get bookingBatch43;

  /// No description provided for @bookingBatch44.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get bookingBatch44;

  /// No description provided for @bookingBatch45.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address'**
  String get bookingBatch45;

  /// No description provided for @bookingBatch46.
  ///
  /// In en, this message translates to:
  /// **'Please select date, start time and end time'**
  String get bookingBatch46;

  /// No description provided for @bookingBatch47.
  ///
  /// In en, this message translates to:
  /// **'End time must be after start time'**
  String get bookingBatch47;

  /// No description provided for @bookingBatch48.
  ///
  /// In en, this message translates to:
  /// **'Could not save your booking. Please try again'**
  String get bookingBatch48;

  /// No description provided for @bookingBatch49.
  ///
  /// In en, this message translates to:
  /// **'Confirm Booking'**
  String get bookingBatch49;

  /// No description provided for @bookingBatch50.
  ///
  /// In en, this message translates to:
  /// **'Caregiver / Nurse Booking'**
  String get bookingBatch50;

  /// No description provided for @bookingBatch51.
  ///
  /// In en, this message translates to:
  /// **'Search caregivers, nurses...'**
  String get bookingBatch51;

  /// No description provided for @bookingBatch52.
  ///
  /// In en, this message translates to:
  /// **'Could not load caregivers'**
  String get bookingBatch52;

  /// No description provided for @bookingBatch53.
  ///
  /// In en, this message translates to:
  /// **'No caregivers found'**
  String get bookingBatch53;

  /// No description provided for @bookingBatch54.
  ///
  /// In en, this message translates to:
  /// **'Save provider'**
  String get bookingBatch54;

  /// No description provided for @bookingBatch55.
  ///
  /// In en, this message translates to:
  /// **'Please log in first.'**
  String get bookingBatch55;

  /// No description provided for @bookingBatch56.
  ///
  /// In en, this message translates to:
  /// **'Provider saved successfully!'**
  String get bookingBatch56;

  /// No description provided for @bookingBatch57.
  ///
  /// In en, this message translates to:
  /// **'Could not save provider'**
  String get bookingBatch57;

  /// No description provided for @bookingBatch58.
  ///
  /// In en, this message translates to:
  /// **'Caregiver Profile'**
  String get bookingBatch58;

  /// No description provided for @bookingBatch59.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get bookingBatch59;

  /// No description provided for @bookingBatch60.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get bookingBatch60;

  /// No description provided for @bookingBatch61.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get bookingBatch61;

  /// No description provided for @bookingBatch62.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get bookingBatch62;

  /// No description provided for @bookingBatch63.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get bookingBatch63;

  /// No description provided for @bookingBatch64.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get bookingBatch64;

  /// No description provided for @bookingBatch65.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookingBatch65;

  /// No description provided for @bookingBatch66.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get bookingBatch66;

  /// No description provided for @bookingBatch67.
  ///
  /// In en, this message translates to:
  /// **'Nurse'**
  String get bookingBatch67;

  /// No description provided for @bookingBatch68.
  ///
  /// In en, this message translates to:
  /// **'Home Care'**
  String get bookingBatch68;

  /// No description provided for @bookingBatch69.
  ///
  /// In en, this message translates to:
  /// **'Elder Care'**
  String get bookingBatch69;

  /// No description provided for @bookingBatch70.
  ///
  /// In en, this message translates to:
  /// **'Home Care Nurse'**
  String get bookingBatch70;

  /// No description provided for @bookingBatch71.
  ///
  /// In en, this message translates to:
  /// **'Patient Care'**
  String get bookingBatch71;

  /// No description provided for @bookingBatch72.
  ///
  /// In en, this message translates to:
  /// **'Post-surgery Care'**
  String get bookingBatch72;

  /// No description provided for @bookingBatch73.
  ///
  /// In en, this message translates to:
  /// **'Registered Nurse'**
  String get bookingBatch73;

  /// No description provided for @bookingBatch74.
  ///
  /// In en, this message translates to:
  /// **'reviews'**
  String get bookingBatch74;

  /// No description provided for @bookingBatch75.
  ///
  /// In en, this message translates to:
  /// **'yrs'**
  String get bookingBatch75;

  /// No description provided for @bookingBatch76.
  ///
  /// In en, this message translates to:
  /// **'hrs'**
  String get bookingBatch76;

  /// No description provided for @bookingBatch77.
  ///
  /// In en, this message translates to:
  /// **'hr'**
  String get bookingBatch77;

  /// No description provided for @bookingBatch78.
  ///
  /// In en, this message translates to:
  /// **'Your booking request for {name} has been submitted and is awaiting confirmation.'**
  String bookingBatch78(String name);

  /// No description provided for @bookingBatch79.
  ///
  /// In en, this message translates to:
  /// **'Your booking with {name} has been successfully cancelled.'**
  String bookingBatch79(String name);

  /// No description provided for @donationBatch1.
  ///
  /// In en, this message translates to:
  /// **'Please choose your blood group'**
  String get donationBatch1;

  /// No description provided for @donationBatch2.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get donationBatch2;

  /// No description provided for @donationBatch3.
  ///
  /// In en, this message translates to:
  /// **'Saved. Location was not available, so your distance will not be shown.'**
  String get donationBatch3;

  /// No description provided for @donationBatch4.
  ///
  /// In en, this message translates to:
  /// **'You are registered as a donor'**
  String get donationBatch4;

  /// No description provided for @donationBatch5.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get donationBatch5;

  /// No description provided for @donationBatch6.
  ///
  /// In en, this message translates to:
  /// **'Become a donor'**
  String get donationBatch6;

  /// No description provided for @donationBatch7.
  ///
  /// In en, this message translates to:
  /// **'Your name, blood group and phone number will be visible to signed-in users who are looking for donors.'**
  String get donationBatch7;

  /// No description provided for @donationBatch8.
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get donationBatch8;

  /// No description provided for @donationBatch9.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get donationBatch9;

  /// No description provided for @donationBatch10.
  ///
  /// In en, this message translates to:
  /// **'Area (optional, e.g. Colombo 03)'**
  String get donationBatch10;

  /// No description provided for @donationBatch11.
  ///
  /// In en, this message translates to:
  /// **'I am available to donate'**
  String get donationBatch11;

  /// No description provided for @donationBatch12.
  ///
  /// In en, this message translates to:
  /// **'Share my location'**
  String get donationBatch12;

  /// No description provided for @donationBatch13.
  ///
  /// In en, this message translates to:
  /// **'Lets people see how far away you are'**
  String get donationBatch13;

  /// No description provided for @donationBatch14.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get donationBatch14;

  /// No description provided for @donationBatch15.
  ///
  /// In en, this message translates to:
  /// **'Blood Donation'**
  String get donationBatch15;

  /// No description provided for @donationBatch16.
  ///
  /// In en, this message translates to:
  /// **'Colombo, Sri Lanka'**
  String get donationBatch16;

  /// No description provided for @donationBatch17.
  ///
  /// In en, this message translates to:
  /// **'Find Donors'**
  String get donationBatch17;

  /// No description provided for @donationBatch18.
  ///
  /// In en, this message translates to:
  /// **'Post Request'**
  String get donationBatch18;

  /// No description provided for @donationBatch19.
  ///
  /// In en, this message translates to:
  /// **'Could not load donors'**
  String get donationBatch19;

  /// No description provided for @donationBatch20.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get donationBatch20;

  /// No description provided for @donationBatch21.
  ///
  /// In en, this message translates to:
  /// **'No donors found for this blood group'**
  String get donationBatch21;

  /// No description provided for @donationBatch22.
  ///
  /// In en, this message translates to:
  /// **'View all donors'**
  String get donationBatch22;

  /// No description provided for @donationBatch23.
  ///
  /// In en, this message translates to:
  /// **'Post Blood Request'**
  String get donationBatch23;

  /// No description provided for @donationBatch24.
  ///
  /// In en, this message translates to:
  /// **'Please select the date needed'**
  String get donationBatch24;

  /// No description provided for @donationBatch25.
  ///
  /// In en, this message translates to:
  /// **'Could not post the request. Please try again.'**
  String get donationBatch25;

  /// No description provided for @donationBatch26.
  ///
  /// In en, this message translates to:
  /// **'Blood request posted successfully'**
  String get donationBatch26;

  /// No description provided for @donationBatch27.
  ///
  /// In en, this message translates to:
  /// **'Patient name'**
  String get donationBatch27;

  /// No description provided for @donationBatch28.
  ///
  /// In en, this message translates to:
  /// **'Enter patient name'**
  String get donationBatch28;

  /// No description provided for @donationBatch29.
  ///
  /// In en, this message translates to:
  /// **'Quantity (units)'**
  String get donationBatch29;

  /// No description provided for @donationBatch30.
  ///
  /// In en, this message translates to:
  /// **'Urgency'**
  String get donationBatch30;

  /// No description provided for @donationBatch31.
  ///
  /// In en, this message translates to:
  /// **'Needed by'**
  String get donationBatch31;

  /// No description provided for @donationBatch32.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get donationBatch32;

  /// No description provided for @donationBatch33.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get donationBatch33;

  /// No description provided for @donationBatch34.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get donationBatch34;

  /// No description provided for @donationBatch35.
  ///
  /// In en, this message translates to:
  /// **'Enter hospital'**
  String get donationBatch35;

  /// No description provided for @donationBatch36.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get donationBatch36;

  /// No description provided for @donationBatch37.
  ///
  /// In en, this message translates to:
  /// **'Enter contact number'**
  String get donationBatch37;

  /// No description provided for @donationBatch38.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get donationBatch38;

  /// No description provided for @donationBatch39.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone app'**
  String get donationBatch39;

  /// No description provided for @donationBatch40.
  ///
  /// In en, this message translates to:
  /// **'Filter Donors'**
  String get donationBatch40;

  /// No description provided for @donationBatch41.
  ///
  /// In en, this message translates to:
  /// **'Available donors only'**
  String get donationBatch41;

  /// No description provided for @donationBatch42.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get donationBatch42;

  /// No description provided for @donationBatch43.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get donationBatch43;

  /// No description provided for @donationBatch44.
  ///
  /// In en, this message translates to:
  /// **'Distance unavailable'**
  String get donationBatch44;

  /// No description provided for @donationBatch45.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get donationBatch45;

  /// No description provided for @donationBatch46.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get donationBatch46;

  /// No description provided for @donationBatch47.
  ///
  /// In en, this message translates to:
  /// **'Donor List'**
  String get donationBatch47;

  /// No description provided for @donationBatch48.
  ///
  /// In en, this message translates to:
  /// **'Search donors by name'**
  String get donationBatch48;

  /// No description provided for @donationBatch49.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get donationBatch49;

  /// No description provided for @donationBatch50.
  ///
  /// In en, this message translates to:
  /// **'No donors match your filters'**
  String get donationBatch50;

  /// No description provided for @donationBatch51.
  ///
  /// In en, this message translates to:
  /// **'Organ Donor Registry'**
  String get donationBatch51;

  /// No description provided for @donationBatch52.
  ///
  /// In en, this message translates to:
  /// **'Become an Organ Donor'**
  String get donationBatch52;

  /// No description provided for @donationBatch53.
  ///
  /// In en, this message translates to:
  /// **'Register your interest in becoming an organ donor and help save lives.'**
  String get donationBatch53;

  /// No description provided for @donationBatch54.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get donationBatch54;

  /// No description provided for @donationBatch55.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get donationBatch55;

  /// No description provided for @donationBatch56.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get donationBatch56;

  /// No description provided for @donationBatch57.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get donationBatch57;

  /// No description provided for @donationBatch58.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get donationBatch58;

  /// No description provided for @donationBatch59.
  ///
  /// In en, this message translates to:
  /// **'Enter your age'**
  String get donationBatch59;

  /// No description provided for @donationBatch60.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid age (18 or above)'**
  String get donationBatch60;

  /// No description provided for @donationBatch61.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get donationBatch61;

  /// No description provided for @donationBatch62.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get donationBatch62;

  /// No description provided for @donationBatch63.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get donationBatch63;

  /// No description provided for @donationBatch64.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get donationBatch64;

  /// No description provided for @donationBatch65.
  ///
  /// In en, this message translates to:
  /// **'Enter your home address'**
  String get donationBatch65;

  /// No description provided for @donationBatch66.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address'**
  String get donationBatch66;

  /// No description provided for @donationBatch67.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get donationBatch67;

  /// No description provided for @donationBatch68.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get donationBatch68;

  /// No description provided for @donationBatch69.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get donationBatch69;

  /// No description provided for @donationBatch70.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get donationBatch70;

  /// No description provided for @donationBatch71.
  ///
  /// In en, this message translates to:
  /// **'Please select your gender'**
  String get donationBatch71;

  /// No description provided for @donationBatch72.
  ///
  /// In en, this message translates to:
  /// **'Organ Donation Information'**
  String get donationBatch72;

  /// No description provided for @donationBatch73.
  ///
  /// In en, this message translates to:
  /// **'Select Organs You Wish to Donate'**
  String get donationBatch73;

  /// No description provided for @donationBatch74.
  ///
  /// In en, this message translates to:
  /// **'Kidneys'**
  String get donationBatch74;

  /// No description provided for @donationBatch75.
  ///
  /// In en, this message translates to:
  /// **'Liver'**
  String get donationBatch75;

  /// No description provided for @donationBatch76.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get donationBatch76;

  /// No description provided for @donationBatch77.
  ///
  /// In en, this message translates to:
  /// **'Lungs'**
  String get donationBatch77;

  /// No description provided for @donationBatch78.
  ///
  /// In en, this message translates to:
  /// **'Pancreas'**
  String get donationBatch78;

  /// No description provided for @donationBatch79.
  ///
  /// In en, this message translates to:
  /// **'Corneas'**
  String get donationBatch79;

  /// No description provided for @donationBatch80.
  ///
  /// In en, this message translates to:
  /// **'I confirm that I understand organ donation and agree to register my interest.'**
  String get donationBatch80;

  /// No description provided for @donationBatch81.
  ///
  /// In en, this message translates to:
  /// **'Register as an Organ Donor'**
  String get donationBatch81;

  /// No description provided for @donationBatch82.
  ///
  /// In en, this message translates to:
  /// **'Your information is stored securely and is only visible to you.'**
  String get donationBatch82;

  /// No description provided for @donationBatch83.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one organ.'**
  String get donationBatch83;

  /// No description provided for @donationBatch84.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your consent.'**
  String get donationBatch84;

  /// No description provided for @donationBatch85.
  ///
  /// In en, this message translates to:
  /// **'Could not save your registration. Please try again.'**
  String get donationBatch85;

  /// No description provided for @donationBatch86.
  ///
  /// In en, this message translates to:
  /// **'Registration Completed'**
  String get donationBatch86;

  /// No description provided for @donationBatch87.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get donationBatch87;

  /// No description provided for @donationBatch88.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get donationBatch88;

  /// No description provided for @donationBatch89.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get donationBatch89;

  /// No description provided for @donationBatch90.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get donationBatch90;

  /// No description provided for @donationBatch91.
  ///
  /// In en, this message translates to:
  /// **'{count} donors found'**
  String donationBatch91(String count);

  /// No description provided for @donationBatch92.
  ///
  /// In en, this message translates to:
  /// **'{count} donors found near you'**
  String donationBatch92(String count);

  /// No description provided for @donationBatch93.
  ///
  /// In en, this message translates to:
  /// **'Maximum distance: {count} km'**
  String donationBatch93(String count);

  /// No description provided for @donationBatch94.
  ///
  /// In en, this message translates to:
  /// **'{count} km away'**
  String donationBatch94(String count);

  /// No description provided for @donationBatch95.
  ///
  /// In en, this message translates to:
  /// **'{count} units'**
  String donationBatch95(String count);

  /// No description provided for @donationBatch96.
  ///
  /// In en, this message translates to:
  /// **'Thank you, {name}!\n\nYour registration has been saved.'**
  String donationBatch96(String name);

  /// No description provided for @pharmacyBatch1.
  ///
  /// In en, this message translates to:
  /// **'All Pharmacies'**
  String get pharmacyBatch1;

  /// No description provided for @pharmacyBatch2.
  ///
  /// In en, this message translates to:
  /// **'Search pharmacy...'**
  String get pharmacyBatch2;

  /// No description provided for @pharmacyBatch3.
  ///
  /// In en, this message translates to:
  /// **'No pharmacies found'**
  String get pharmacyBatch3;

  /// No description provided for @pharmacyBatch4.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get pharmacyBatch4;

  /// No description provided for @pharmacyBatch5.
  ///
  /// In en, this message translates to:
  /// **'No orders yet'**
  String get pharmacyBatch5;

  /// No description provided for @pharmacyBatch6.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get pharmacyBatch6;

  /// No description provided for @pharmacyBatch7.
  ///
  /// In en, this message translates to:
  /// **'Search Medicine'**
  String get pharmacyBatch7;

  /// No description provided for @pharmacyBatch8.
  ///
  /// In en, this message translates to:
  /// **'Search medicine...'**
  String get pharmacyBatch8;

  /// No description provided for @pharmacyBatch9.
  ///
  /// In en, this message translates to:
  /// **'No medicines found'**
  String get pharmacyBatch9;

  /// No description provided for @pharmacyBatch10.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get pharmacyBatch10;

  /// No description provided for @pharmacyBatch11.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get pharmacyBatch11;

  /// No description provided for @pharmacyBatch12.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get pharmacyBatch12;

  /// No description provided for @pharmacyBatch13.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pharmacyBatch13;

  /// No description provided for @pharmacyBatch14.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get pharmacyBatch14;

  /// No description provided for @pharmacyBatch15.
  ///
  /// In en, this message translates to:
  /// **'Enter delivery address'**
  String get pharmacyBatch15;

  /// No description provided for @pharmacyBatch16.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get pharmacyBatch16;

  /// No description provided for @pharmacyBatch17.
  ///
  /// In en, this message translates to:
  /// **'Enter contact number'**
  String get pharmacyBatch17;

  /// No description provided for @pharmacyBatch18.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get pharmacyBatch18;

  /// No description provided for @pharmacyBatch19.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get pharmacyBatch19;

  /// No description provided for @pharmacyBatch20.
  ///
  /// In en, this message translates to:
  /// **'Confirm Order'**
  String get pharmacyBatch20;

  /// No description provided for @pharmacyBatch21.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get pharmacyBatch21;

  /// No description provided for @pharmacyBatch22.
  ///
  /// In en, this message translates to:
  /// **'Could not load demo data'**
  String get pharmacyBatch22;

  /// No description provided for @pharmacyBatch23.
  ///
  /// In en, this message translates to:
  /// **'Medicine & Pharmacy'**
  String get pharmacyBatch23;

  /// No description provided for @pharmacyBatch24.
  ///
  /// In en, this message translates to:
  /// **'Colombo, Sri Lanka'**
  String get pharmacyBatch24;

  /// No description provided for @pharmacyBatch25.
  ///
  /// In en, this message translates to:
  /// **'Search medicine, pharmacy...'**
  String get pharmacyBatch25;

  /// No description provided for @pharmacyBatch26.
  ///
  /// In en, this message translates to:
  /// **'Nearby Pharmacies'**
  String get pharmacyBatch26;

  /// No description provided for @pharmacyBatch27.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get pharmacyBatch27;

  /// No description provided for @pharmacyBatch28.
  ///
  /// In en, this message translates to:
  /// **'Could not load pharmacies'**
  String get pharmacyBatch28;

  /// No description provided for @pharmacyBatch29.
  ///
  /// In en, this message translates to:
  /// **'No pharmacies yet'**
  String get pharmacyBatch29;

  /// No description provided for @pharmacyBatch30.
  ///
  /// In en, this message translates to:
  /// **'Load demo pharmacies'**
  String get pharmacyBatch30;

  /// No description provided for @pharmacyBatch31.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pharmacyBatch31;

  /// No description provided for @pharmacyBatch32.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get pharmacyBatch32;

  /// No description provided for @pharmacyBatch33.
  ///
  /// In en, this message translates to:
  /// **'Express Delivery'**
  String get pharmacyBatch33;

  /// No description provided for @pharmacyBatch34.
  ///
  /// In en, this message translates to:
  /// **'Open 24/7'**
  String get pharmacyBatch34;

  /// No description provided for @pharmacyBatch35.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get pharmacyBatch35;

  /// No description provided for @pharmacyBatch36.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get pharmacyBatch36;

  /// No description provided for @pharmacyBatch37.
  ///
  /// In en, this message translates to:
  /// **'Placed'**
  String get pharmacyBatch37;

  /// No description provided for @pharmacyMessage1.
  ///
  /// In en, this message translates to:
  /// **'{value} pharmacies found'**
  String pharmacyMessage1(int value);

  /// No description provided for @pharmacyMessage2.
  ///
  /// In en, this message translates to:
  /// **'{value} result(s)'**
  String pharmacyMessage2(int value);

  /// No description provided for @pharmacyMessage3.
  ///
  /// In en, this message translates to:
  /// **'Deliver to: {value}'**
  String pharmacyMessage3(String value);

  /// No description provided for @pharmacyMessage4.
  ///
  /// In en, this message translates to:
  /// **'Contact: {value}'**
  String pharmacyMessage4(String value);

  /// No description provided for @pharmacyMessage5.
  ///
  /// In en, this message translates to:
  /// **'Order {value} placed'**
  String pharmacyMessage5(String value);

  /// No description provided for @pharmacyMessage6.
  ///
  /// In en, this message translates to:
  /// **'Order {value}'**
  String pharmacyMessage6(String value);

  /// No description provided for @pharmacyMessage7.
  ///
  /// In en, this message translates to:
  /// **'Search \"{value}\" in medicines'**
  String pharmacyMessage7(String value);

  /// No description provided for @emergencyBatch1.
  ///
  /// In en, this message translates to:
  /// **'Emergency Transport'**
  String get emergencyBatch1;

  /// No description provided for @emergencyBatch2.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access demo requests.'**
  String get emergencyBatch2;

  /// No description provided for @emergencyBatch3.
  ///
  /// In en, this message translates to:
  /// **'Demo request updated successfully!'**
  String get emergencyBatch3;

  /// No description provided for @emergencyBatch4.
  ///
  /// In en, this message translates to:
  /// **'Demo request saved to history only!'**
  String get emergencyBatch4;

  /// No description provided for @emergencyBatch5.
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Check Firebase rules.'**
  String get emergencyBatch5;

  /// No description provided for @emergencyBatch6.
  ///
  /// In en, this message translates to:
  /// **'Unable to save demo request.'**
  String get emergencyBatch6;

  /// No description provided for @emergencyBatch7.
  ///
  /// In en, this message translates to:
  /// **'Invalid request details.'**
  String get emergencyBatch7;

  /// No description provided for @emergencyBatch8.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get emergencyBatch8;

  /// No description provided for @emergencyBatch9.
  ///
  /// In en, this message translates to:
  /// **'Delete Request'**
  String get emergencyBatch9;

  /// No description provided for @emergencyBatch10.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this demo transport request?'**
  String get emergencyBatch10;

  /// No description provided for @emergencyBatch11.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get emergencyBatch11;

  /// No description provided for @emergencyBatch12.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get emergencyBatch12;

  /// No description provided for @emergencyBatch13.
  ///
  /// In en, this message translates to:
  /// **'Demo request deleted!'**
  String get emergencyBatch13;

  /// No description provided for @emergencyBatch14.
  ///
  /// In en, this message translates to:
  /// **'Permission denied.'**
  String get emergencyBatch14;

  /// No description provided for @emergencyBatch15.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete request.'**
  String get emergencyBatch15;

  /// No description provided for @emergencyBatch16.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete demo request.'**
  String get emergencyBatch16;

  /// No description provided for @emergencyBatch17.
  ///
  /// In en, this message translates to:
  /// **'Pending synchronization'**
  String get emergencyBatch17;

  /// No description provided for @emergencyBatch18.
  ///
  /// In en, this message translates to:
  /// **'Please enter contact number'**
  String get emergencyBatch18;

  /// No description provided for @emergencyBatch19.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid contact number'**
  String get emergencyBatch19;

  /// No description provided for @emergencyBatch20.
  ///
  /// In en, this message translates to:
  /// **'Unable to load request history. Check your connection and Firebase permissions.'**
  String get emergencyBatch20;

  /// No description provided for @emergencyBatch21.
  ///
  /// In en, this message translates to:
  /// **'Request History'**
  String get emergencyBatch21;

  /// No description provided for @emergencyBatch22.
  ///
  /// In en, this message translates to:
  /// **'Edit Request'**
  String get emergencyBatch22;

  /// No description provided for @emergencyBatch23.
  ///
  /// In en, this message translates to:
  /// **'Pickup:'**
  String get emergencyBatch23;

  /// No description provided for @emergencyBatch24.
  ///
  /// In en, this message translates to:
  /// **'Contact:'**
  String get emergencyBatch24;

  /// No description provided for @emergencyBatch25.
  ///
  /// In en, this message translates to:
  /// **'Details:'**
  String get emergencyBatch25;

  /// No description provided for @emergencyBatch26.
  ///
  /// In en, this message translates to:
  /// **'Submitted:'**
  String get emergencyBatch26;

  /// No description provided for @emergencyBatch27.
  ///
  /// In en, this message translates to:
  /// **'Status: Demo Only'**
  String get emergencyBatch27;

  /// No description provided for @emergencyBatch28.
  ///
  /// In en, this message translates to:
  /// **'Emergency Transport Request'**
  String get emergencyBatch28;

  /// No description provided for @emergencyBatch29.
  ///
  /// In en, this message translates to:
  /// **'DEMO ONLY - This form does not contact an ambulance or emergency service. For a real emergency in Sri Lanka, call 1990 directly. Use fictional information only.'**
  String get emergencyBatch29;

  /// No description provided for @emergencyBatch30.
  ///
  /// In en, this message translates to:
  /// **'Pickup Location'**
  String get emergencyBatch30;

  /// No description provided for @emergencyBatch31.
  ///
  /// In en, this message translates to:
  /// **'Please enter pickup location'**
  String get emergencyBatch31;

  /// No description provided for @emergencyBatch32.
  ///
  /// In en, this message translates to:
  /// **'Pickup location is too long'**
  String get emergencyBatch32;

  /// No description provided for @emergencyBatch33.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get emergencyBatch33;

  /// No description provided for @emergencyBatch34.
  ///
  /// In en, this message translates to:
  /// **'Emergency Details (Optional)'**
  String get emergencyBatch34;

  /// No description provided for @emergencyBatch35.
  ///
  /// In en, this message translates to:
  /// **'Emergency details are too long'**
  String get emergencyBatch35;

  /// No description provided for @emergencyBatch36.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get emergencyBatch36;

  /// No description provided for @emergencyBatch37.
  ///
  /// In en, this message translates to:
  /// **'Submit Demo Request'**
  String get emergencyBatch37;

  /// No description provided for @emergencyBatch38.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get emergencyBatch38;

  /// No description provided for @emergencyBatch39.
  ///
  /// In en, this message translates to:
  /// **'Cancel Editing'**
  String get emergencyBatch39;

  /// No description provided for @emergencyBatch40.
  ///
  /// In en, this message translates to:
  /// **'National Hospital\nColombo'**
  String get emergencyBatch40;

  /// No description provided for @emergencyBatch41.
  ///
  /// In en, this message translates to:
  /// **'Demo ambulance'**
  String get emergencyBatch41;

  /// No description provided for @emergencyBatch42.
  ///
  /// In en, this message translates to:
  /// **'Not live. For emergencies call 1990.'**
  String get emergencyBatch42;

  /// No description provided for @emergencyBatch43.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get emergencyBatch43;

  /// No description provided for @emergencyBatch44.
  ///
  /// In en, this message translates to:
  /// **'Ambulance  •  WP ABC 1234'**
  String get emergencyBatch44;

  /// No description provided for @emergencyBatch45.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get emergencyBatch45;

  /// No description provided for @emergencyBatch46.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get emergencyBatch46;

  /// No description provided for @rentalBatch1.
  ///
  /// In en, this message translates to:
  /// **'Medical Equipment Rental'**
  String get rentalBatch1;

  /// No description provided for @rentalBatch2.
  ///
  /// In en, this message translates to:
  /// **'Available Medical Equipment'**
  String get rentalBatch2;

  /// No description provided for @rentalBatch3.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair'**
  String get rentalBatch3;

  /// No description provided for @rentalBatch4.
  ///
  /// In en, this message translates to:
  /// **'Hospital Bed'**
  String get rentalBatch4;

  /// No description provided for @rentalBatch5.
  ///
  /// In en, this message translates to:
  /// **'Oxygen Concentrator'**
  String get rentalBatch5;

  /// No description provided for @rentalBatch6.
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Monitor'**
  String get rentalBatch6;

  /// No description provided for @rentalBatch7.
  ///
  /// In en, this message translates to:
  /// **'Comfortable wheelchair for daily mobility.'**
  String get rentalBatch7;

  /// No description provided for @rentalBatch8.
  ///
  /// In en, this message translates to:
  /// **'Adjustable bed for home patient care.'**
  String get rentalBatch8;

  /// No description provided for @rentalBatch9.
  ///
  /// In en, this message translates to:
  /// **'Equipment to support oxygen therapy.'**
  String get rentalBatch9;

  /// No description provided for @rentalBatch10.
  ///
  /// In en, this message translates to:
  /// **'Monitor blood pressure at home.'**
  String get rentalBatch10;

  /// No description provided for @rentalBatch11.
  ///
  /// In en, this message translates to:
  /// **'Rent Now'**
  String get rentalBatch11;

  /// No description provided for @rentalBatch12.
  ///
  /// In en, this message translates to:
  /// **'Duration (days)'**
  String get rentalBatch12;

  /// No description provided for @rentalBatch13.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get rentalBatch13;

  /// No description provided for @rentalBatch14.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get rentalBatch14;

  /// No description provided for @rentalBatch15.
  ///
  /// In en, this message translates to:
  /// **'Enter delivery address'**
  String get rentalBatch15;

  /// No description provided for @rentalBatch16.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get rentalBatch16;

  /// No description provided for @rentalBatch17.
  ///
  /// In en, this message translates to:
  /// **'Send Request'**
  String get rentalBatch17;

  /// No description provided for @rentalBatch18.
  ///
  /// In en, this message translates to:
  /// **'Could not send the request. Please try again.'**
  String get rentalBatch18;

  /// No description provided for @rentalBatch19.
  ///
  /// In en, this message translates to:
  /// **'Baby Equipment Rental'**
  String get rentalBatch19;

  /// No description provided for @rentalBatch20.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access rental requests.'**
  String get rentalBatch20;

  /// No description provided for @rentalBatch21.
  ///
  /// In en, this message translates to:
  /// **'Baby Stroller'**
  String get rentalBatch21;

  /// No description provided for @rentalBatch22.
  ///
  /// In en, this message translates to:
  /// **'Baby Crib'**
  String get rentalBatch22;

  /// No description provided for @rentalBatch23.
  ///
  /// In en, this message translates to:
  /// **'Baby Car Seat'**
  String get rentalBatch23;

  /// No description provided for @rentalBatch24.
  ///
  /// In en, this message translates to:
  /// **'Baby Walker'**
  String get rentalBatch24;

  /// No description provided for @rentalBatch25.
  ///
  /// In en, this message translates to:
  /// **'Baby High Chair'**
  String get rentalBatch25;

  /// No description provided for @rentalBatch26.
  ///
  /// In en, this message translates to:
  /// **'Baby Carrier'**
  String get rentalBatch26;

  /// No description provided for @rentalBatch27.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid rental duration.'**
  String get rentalBatch27;

  /// No description provided for @rentalBatch28.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid delivery address.'**
  String get rentalBatch28;

  /// No description provided for @rentalBatch29.
  ///
  /// In en, this message translates to:
  /// **'Rental request updated!'**
  String get rentalBatch29;

  /// No description provided for @rentalBatch30.
  ///
  /// In en, this message translates to:
  /// **'Rental request saved to history!'**
  String get rentalBatch30;

  /// No description provided for @rentalBatch31.
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Check Firebase rules.'**
  String get rentalBatch31;

  /// No description provided for @rentalBatch32.
  ///
  /// In en, this message translates to:
  /// **'Unable to save rental request.'**
  String get rentalBatch32;

  /// No description provided for @rentalBatch33.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get rentalBatch33;

  /// No description provided for @rentalBatch34.
  ///
  /// In en, this message translates to:
  /// **'Delete Rental Request'**
  String get rentalBatch34;

  /// No description provided for @rentalBatch35.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this rental request?'**
  String get rentalBatch35;

  /// No description provided for @rentalBatch36.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get rentalBatch36;

  /// No description provided for @rentalBatch37.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get rentalBatch37;

  /// No description provided for @rentalBatch38.
  ///
  /// In en, this message translates to:
  /// **'Rental request deleted!'**
  String get rentalBatch38;

  /// No description provided for @rentalBatch39.
  ///
  /// In en, this message translates to:
  /// **'Permission denied.'**
  String get rentalBatch39;

  /// No description provided for @rentalBatch40.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete rental request.'**
  String get rentalBatch40;

  /// No description provided for @rentalBatch41.
  ///
  /// In en, this message translates to:
  /// **'Unable to load rental requests.'**
  String get rentalBatch41;

  /// No description provided for @rentalBatch42.
  ///
  /// In en, this message translates to:
  /// **'No rental requests saved yet.'**
  String get rentalBatch42;

  /// No description provided for @rentalBatch43.
  ///
  /// In en, this message translates to:
  /// **'Pending synchronization'**
  String get rentalBatch43;

  /// No description provided for @rentalBatch44.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get rentalBatch44;

  /// No description provided for @rentalBatch45.
  ///
  /// In en, this message translates to:
  /// **'Rent Baby Equipment'**
  String get rentalBatch45;

  /// No description provided for @rentalBatch46.
  ///
  /// In en, this message translates to:
  /// **'Select Equipment'**
  String get rentalBatch46;

  /// No description provided for @rentalBatch47.
  ///
  /// In en, this message translates to:
  /// **'Rental Duration (Days)'**
  String get rentalBatch47;

  /// No description provided for @rentalBatch48.
  ///
  /// In en, this message translates to:
  /// **'Example: 7'**
  String get rentalBatch48;

  /// No description provided for @rentalBatch49.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number of days'**
  String get rentalBatch49;

  /// No description provided for @rentalBatch50.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get rentalBatch50;

  /// No description provided for @rentalBatch51.
  ///
  /// In en, this message translates to:
  /// **'Please enter delivery address'**
  String get rentalBatch51;

  /// No description provided for @rentalBatch52.
  ///
  /// In en, this message translates to:
  /// **'Delivery address is too long'**
  String get rentalBatch52;

  /// No description provided for @rentalBatch53.
  ///
  /// In en, this message translates to:
  /// **'Submit Rental Request'**
  String get rentalBatch53;

  /// No description provided for @rentalBatch54.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get rentalBatch54;

  /// No description provided for @rentalBatch55.
  ///
  /// In en, this message translates to:
  /// **'Cancel Editing'**
  String get rentalBatch55;

  /// No description provided for @rentalBatch56.
  ///
  /// In en, this message translates to:
  /// **'Rental Request History'**
  String get rentalBatch56;

  /// No description provided for @rentalBatch57.
  ///
  /// In en, this message translates to:
  /// **'Demo only. Rental requests are saved to the database but are not sent to equipment providers. Use fictional information only. Availability, pricing, and safety must be confirmed with a real provider.'**
  String get rentalBatch57;

  /// No description provided for @rentalBatch58.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get rentalBatch58;

  /// No description provided for @rentalBatch59.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get rentalBatch59;

  /// No description provided for @rentalBatch60.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get rentalBatch60;

  /// No description provided for @rentalBatch61.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get rentalBatch61;

  /// No description provided for @rentalBatch62.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get rentalBatch62;

  /// No description provided for @rentalBatch63.
  ///
  /// In en, this message translates to:
  /// **'Rent {equipment}'**
  String rentalBatch63(String equipment);

  /// No description provided for @rentalBatch64.
  ///
  /// In en, this message translates to:
  /// **'{equipment} rental request sent'**
  String rentalBatch64(String equipment);

  /// No description provided for @rentalBatch65.
  ///
  /// In en, this message translates to:
  /// **'Rs. {amount} / day'**
  String rentalBatch65(String amount);

  /// No description provided for @childCareBatch1.
  ///
  /// In en, this message translates to:
  /// **'Sick Child Care'**
  String get childCareBatch1;

  /// No description provided for @childCareBatch2.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access child care.'**
  String get childCareBatch2;

  /// No description provided for @childCareBatch3.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid age.'**
  String get childCareBatch3;

  /// No description provided for @childCareBatch4.
  ///
  /// In en, this message translates to:
  /// **'Request saved successfully!'**
  String get childCareBatch4;

  /// No description provided for @childCareBatch5.
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Check Firebase rules.'**
  String get childCareBatch5;

  /// No description provided for @childCareBatch6.
  ///
  /// In en, this message translates to:
  /// **'Unable to save request. Please try again.'**
  String get childCareBatch6;

  /// No description provided for @childCareBatch7.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get childCareBatch7;

  /// No description provided for @childCareBatch8.
  ///
  /// In en, this message translates to:
  /// **'Request status updated successfully!'**
  String get childCareBatch8;

  /// No description provided for @childCareBatch9.
  ///
  /// In en, this message translates to:
  /// **'Permission denied.'**
  String get childCareBatch9;

  /// No description provided for @childCareBatch10.
  ///
  /// In en, this message translates to:
  /// **'Unable to update request status.'**
  String get childCareBatch10;

  /// No description provided for @childCareBatch11.
  ///
  /// In en, this message translates to:
  /// **'Delete Request'**
  String get childCareBatch11;

  /// No description provided for @childCareBatch12.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this request?'**
  String get childCareBatch12;

  /// No description provided for @childCareBatch13.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get childCareBatch13;

  /// No description provided for @childCareBatch14.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get childCareBatch14;

  /// No description provided for @childCareBatch15.
  ///
  /// In en, this message translates to:
  /// **'Request deleted successfully!'**
  String get childCareBatch15;

  /// No description provided for @childCareBatch16.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete request.'**
  String get childCareBatch16;

  /// No description provided for @childCareBatch17.
  ///
  /// In en, this message translates to:
  /// **'Unable to load requests. Check Firebase permissions.'**
  String get childCareBatch17;

  /// No description provided for @childCareBatch18.
  ///
  /// In en, this message translates to:
  /// **'No requests added yet.'**
  String get childCareBatch18;

  /// No description provided for @childCareBatch19.
  ///
  /// In en, this message translates to:
  /// **'Age:'**
  String get childCareBatch19;

  /// No description provided for @childCareBatch20.
  ///
  /// In en, this message translates to:
  /// **'Concern:'**
  String get childCareBatch20;

  /// No description provided for @childCareBatch21.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get childCareBatch21;

  /// No description provided for @childCareBatch22.
  ///
  /// In en, this message translates to:
  /// **'Delete request'**
  String get childCareBatch22;

  /// No description provided for @childCareBatch23.
  ///
  /// In en, this message translates to:
  /// **'Request Child Care'**
  String get childCareBatch23;

  /// No description provided for @childCareBatch24.
  ///
  /// In en, this message translates to:
  /// **'Enter your child details below.'**
  String get childCareBatch24;

  /// No description provided for @childCareBatch25.
  ///
  /// In en, this message translates to:
  /// **'Child Name'**
  String get childCareBatch25;

  /// No description provided for @childCareBatch26.
  ///
  /// In en, this message translates to:
  /// **'Please enter child name'**
  String get childCareBatch26;

  /// No description provided for @childCareBatch27.
  ///
  /// In en, this message translates to:
  /// **'Child name is too long'**
  String get childCareBatch27;

  /// No description provided for @childCareBatch28.
  ///
  /// In en, this message translates to:
  /// **'Child Age (Years)'**
  String get childCareBatch28;

  /// No description provided for @childCareBatch29.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid age (0-17)'**
  String get childCareBatch29;

  /// No description provided for @childCareBatch30.
  ///
  /// In en, this message translates to:
  /// **'Symptoms / Health Concerns'**
  String get childCareBatch30;

  /// No description provided for @childCareBatch31.
  ///
  /// In en, this message translates to:
  /// **'Please describe the concern'**
  String get childCareBatch31;

  /// No description provided for @childCareBatch32.
  ///
  /// In en, this message translates to:
  /// **'Description is too long'**
  String get childCareBatch32;

  /// No description provided for @childCareBatch33.
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get childCareBatch33;

  /// No description provided for @childCareBatch34.
  ///
  /// In en, this message translates to:
  /// **'Demo only: Requests are saved to the database but are not sent to a care provider. Use fictional information only. For emergencies, contact local emergency services.'**
  String get childCareBatch34;

  /// No description provided for @childCareBatch35.
  ///
  /// In en, this message translates to:
  /// **'Request History'**
  String get childCareBatch35;

  /// No description provided for @childCareBatch36.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get childCareBatch36;

  /// No description provided for @childCareBatch37.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get childCareBatch37;

  /// No description provided for @childCareBatch38.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get childCareBatch38;

  /// No description provided for @requestsBatch1.
  ///
  /// In en, this message translates to:
  /// **'Demo Conversations'**
  String get requestsBatch1;

  /// No description provided for @requestsBatch2.
  ///
  /// In en, this message translates to:
  /// **'CareLink Support'**
  String get requestsBatch2;

  /// No description provided for @requestsBatch3.
  ///
  /// In en, this message translates to:
  /// **'Support conversation'**
  String get requestsBatch3;

  /// No description provided for @requestsBatch4.
  ///
  /// In en, this message translates to:
  /// **'Caregiver conversation'**
  String get requestsBatch4;

  /// No description provided for @requestsBatch5.
  ///
  /// In en, this message translates to:
  /// **'Medical Services'**
  String get requestsBatch5;

  /// No description provided for @requestsBatch6.
  ///
  /// In en, this message translates to:
  /// **'Medical service conversation'**
  String get requestsBatch6;

  /// No description provided for @requestsBatch7.
  ///
  /// In en, this message translates to:
  /// **'Demo chat. Messages are stored locally only.'**
  String get requestsBatch7;

  /// No description provided for @requestsBatch8.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation'**
  String get requestsBatch8;

  /// No description provided for @requestsBatch9.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get requestsBatch9;

  /// No description provided for @requestsBatch10.
  ///
  /// In en, this message translates to:
  /// **'Demo request cancelled'**
  String get requestsBatch10;

  /// No description provided for @requestsBatch11.
  ///
  /// In en, this message translates to:
  /// **'Request deleted'**
  String get requestsBatch11;

  /// No description provided for @requestsBatch12.
  ///
  /// In en, this message translates to:
  /// **'No Requests Yet'**
  String get requestsBatch12;

  /// No description provided for @requestsBatch13.
  ///
  /// In en, this message translates to:
  /// **'Your submitted requests will appear here.'**
  String get requestsBatch13;

  /// No description provided for @requestsBatch14.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get requestsBatch14;

  /// No description provided for @requestsBatch15.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get requestsBatch15;

  /// No description provided for @requestsBatch16.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get requestsBatch16;

  /// No description provided for @requestsBatch17.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get requestsBatch17;

  /// No description provided for @requestsBatch18.
  ///
  /// In en, this message translates to:
  /// **'Demo Only'**
  String get requestsBatch18;

  /// No description provided for @requestsBatch19.
  ///
  /// In en, this message translates to:
  /// **'Urgent Caregiver'**
  String get requestsBatch19;

  /// No description provided for @requestsBatch20.
  ///
  /// In en, this message translates to:
  /// **'Demo request saved locally. No request was dispatched.'**
  String get requestsBatch20;

  /// No description provided for @requestsBatch21.
  ///
  /// In en, this message translates to:
  /// **'Please complete this field'**
  String get requestsBatch21;

  /// No description provided for @requestsBatch22.
  ///
  /// In en, this message translates to:
  /// **'Urgent Help Request'**
  String get requestsBatch22;

  /// No description provided for @requestsBatch23.
  ///
  /// In en, this message translates to:
  /// **'Request Urgent Assistance'**
  String get requestsBatch23;

  /// No description provided for @requestsBatch24.
  ///
  /// In en, this message translates to:
  /// **'Demo only. This form does not contact emergency services. For a real medical emergency, call 1990.'**
  String get requestsBatch24;

  /// No description provided for @requestsBatch25.
  ///
  /// In en, this message translates to:
  /// **'Select Service'**
  String get requestsBatch25;

  /// No description provided for @requestsBatch26.
  ///
  /// In en, this message translates to:
  /// **'Please select a service'**
  String get requestsBatch26;

  /// No description provided for @requestsBatch27.
  ///
  /// In en, this message translates to:
  /// **'Patient Name'**
  String get requestsBatch27;

  /// No description provided for @requestsBatch28.
  ///
  /// In en, this message translates to:
  /// **'Additional Details'**
  String get requestsBatch28;

  /// No description provided for @requestsBatch29.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view your requests.'**
  String get requestsBatch29;

  /// No description provided for @requestsBatch30.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get requestsBatch30;

  /// No description provided for @requestsBatch31.
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get requestsBatch31;

  /// No description provided for @requestsBatch32.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get requestsBatch32;

  /// No description provided for @requestsBatch33.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get requestsBatch33;

  /// No description provided for @requestsBatch34.
  ///
  /// In en, this message translates to:
  /// **'Duration (Days)'**
  String get requestsBatch34;

  /// No description provided for @requestsBatch35.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get requestsBatch35;

  /// No description provided for @requestsBatch36.
  ///
  /// In en, this message translates to:
  /// **'Requested Appointment'**
  String get requestsBatch36;

  /// No description provided for @requestsBatch37.
  ///
  /// In en, this message translates to:
  /// **'Appointment Date'**
  String get requestsBatch37;

  /// No description provided for @requestsBatch38.
  ///
  /// In en, this message translates to:
  /// **'Appointment Time'**
  String get requestsBatch38;

  /// No description provided for @requestsBatch39.
  ///
  /// In en, this message translates to:
  /// **'Emergency Details'**
  String get requestsBatch39;

  /// No description provided for @requestsBatch40.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get requestsBatch40;

  /// No description provided for @requestsBatch41.
  ///
  /// In en, this message translates to:
  /// **'Your child care requests will appear here.'**
  String get requestsBatch41;

  /// No description provided for @requestsBatch42.
  ///
  /// In en, this message translates to:
  /// **'Demo only. No ambulance or emergency service has been contacted.'**
  String get requestsBatch42;

  /// No description provided for @requestsBatch43.
  ///
  /// In en, this message translates to:
  /// **'Loaded Requests'**
  String get requestsBatch43;

  /// No description provided for @requestsBatch44.
  ///
  /// In en, this message translates to:
  /// **'Total Requests'**
  String get requestsBatch44;

  /// No description provided for @requestsBatch45.
  ///
  /// In en, this message translates to:
  /// **'Unable to load'**
  String get requestsBatch45;

  /// No description provided for @requestsBatch46.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and Firebase permissions.'**
  String get requestsBatch46;

  /// No description provided for @requestsBatch47.
  ///
  /// In en, this message translates to:
  /// **'Pediatrician Appointment'**
  String get requestsBatch47;

  /// No description provided for @babyRecordFinal1.
  ///
  /// In en, this message translates to:
  /// **'Unable to verify login.'**
  String get babyRecordFinal1;

  /// No description provided for @babyRecordFinal2.
  ///
  /// In en, this message translates to:
  /// **'Baby Health Record'**
  String get babyRecordFinal2;

  /// No description provided for @babyRecordFinal3.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access health records.'**
  String get babyRecordFinal3;

  /// No description provided for @babyRecordFinal4.
  ///
  /// In en, this message translates to:
  /// **'Editing baby profile'**
  String get babyRecordFinal4;

  /// No description provided for @babyRecordFinal5.
  ///
  /// In en, this message translates to:
  /// **'Please select date of birth'**
  String get babyRecordFinal5;

  /// No description provided for @babyRecordFinal6.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid measurements'**
  String get babyRecordFinal6;

  /// No description provided for @babyRecordFinal7.
  ///
  /// In en, this message translates to:
  /// **'Baby profile updated successfully!'**
  String get babyRecordFinal7;

  /// No description provided for @babyRecordFinal8.
  ///
  /// In en, this message translates to:
  /// **'Baby profile saved successfully!'**
  String get babyRecordFinal8;

  /// No description provided for @babyRecordFinal9.
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Check Firebase rules.'**
  String get babyRecordFinal9;

  /// No description provided for @babyRecordFinal10.
  ///
  /// In en, this message translates to:
  /// **'Unable to save profile. Please try again.'**
  String get babyRecordFinal10;

  /// No description provided for @babyRecordFinal11.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get babyRecordFinal11;

  /// No description provided for @babyRecordFinal12.
  ///
  /// In en, this message translates to:
  /// **'Delete Record'**
  String get babyRecordFinal12;

  /// No description provided for @babyRecordFinal13.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete this baby health record?'**
  String get babyRecordFinal13;

  /// No description provided for @babyRecordFinal14.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get babyRecordFinal14;

  /// No description provided for @babyRecordFinal15.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get babyRecordFinal15;

  /// No description provided for @babyRecordFinal16.
  ///
  /// In en, this message translates to:
  /// **'Record deleted successfully!'**
  String get babyRecordFinal16;

  /// No description provided for @babyRecordFinal17.
  ///
  /// In en, this message translates to:
  /// **'Permission denied.'**
  String get babyRecordFinal17;

  /// No description provided for @babyRecordFinal18.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete record.'**
  String get babyRecordFinal18;

  /// No description provided for @babyRecordFinal19.
  ///
  /// In en, this message translates to:
  /// **'Unable to load health records. Check your connection and permissions.'**
  String get babyRecordFinal19;

  /// No description provided for @babyRecordFinal20.
  ///
  /// In en, this message translates to:
  /// **'No health records saved yet.'**
  String get babyRecordFinal20;

  /// No description provided for @babyRecordFinal21.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get babyRecordFinal21;

  /// No description provided for @babyRecordFinal22.
  ///
  /// In en, this message translates to:
  /// **'Pending synchronization'**
  String get babyRecordFinal22;

  /// No description provided for @babyRecordFinal23.
  ///
  /// In en, this message translates to:
  /// **'DOB'**
  String get babyRecordFinal23;

  /// No description provided for @babyRecordFinal24.
  ///
  /// In en, this message translates to:
  /// **'Blood Group'**
  String get babyRecordFinal24;

  /// No description provided for @babyRecordFinal25.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get babyRecordFinal25;

  /// No description provided for @babyRecordFinal26.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get babyRecordFinal26;

  /// No description provided for @babyRecordFinal27.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get babyRecordFinal27;

  /// No description provided for @babyRecordFinal28.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get babyRecordFinal28;

  /// No description provided for @babyRecordFinal29.
  ///
  /// In en, this message translates to:
  /// **'Edit record'**
  String get babyRecordFinal29;

  /// No description provided for @babyRecordFinal30.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get babyRecordFinal30;

  /// No description provided for @babyRecordFinal31.
  ///
  /// In en, this message translates to:
  /// **'Baby Profile'**
  String get babyRecordFinal31;

  /// No description provided for @babyRecordFinal32.
  ///
  /// In en, this message translates to:
  /// **'Edit Baby Profile'**
  String get babyRecordFinal32;

  /// No description provided for @babyRecordFinal33.
  ///
  /// In en, this message translates to:
  /// **'Baby Name'**
  String get babyRecordFinal33;

  /// No description provided for @babyRecordFinal34.
  ///
  /// In en, this message translates to:
  /// **'Enter baby name'**
  String get babyRecordFinal34;

  /// No description provided for @babyRecordFinal35.
  ///
  /// In en, this message translates to:
  /// **'Select Date of Birth'**
  String get babyRecordFinal35;

  /// No description provided for @babyRecordFinal36.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get babyRecordFinal36;

  /// No description provided for @babyRecordFinal37.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get babyRecordFinal37;

  /// No description provided for @babyRecordFinal38.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid weight'**
  String get babyRecordFinal38;

  /// No description provided for @babyRecordFinal39.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get babyRecordFinal39;

  /// No description provided for @babyRecordFinal40.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid height'**
  String get babyRecordFinal40;

  /// No description provided for @babyRecordFinal41.
  ///
  /// In en, this message translates to:
  /// **'Save Baby Profile'**
  String get babyRecordFinal41;

  /// No description provided for @babyRecordFinal42.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get babyRecordFinal42;

  /// No description provided for @babyRecordFinal43.
  ///
  /// In en, this message translates to:
  /// **'Cancel Editing'**
  String get babyRecordFinal43;

  /// No description provided for @babyRecordFinal44.
  ///
  /// In en, this message translates to:
  /// **'Baby Health Record History'**
  String get babyRecordFinal44;

  /// No description provided for @babyRecordFinal45.
  ///
  /// In en, this message translates to:
  /// **'Student prototype. Use fictional health information only.'**
  String get babyRecordFinal45;

  /// No description provided for @pediatricFinal1.
  ///
  /// In en, this message translates to:
  /// **'Pediatrician Locator'**
  String get pediatricFinal1;

  /// No description provided for @pediatricFinal2.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access appointments.'**
  String get pediatricFinal2;

  /// No description provided for @pediatricFinal3.
  ///
  /// In en, this message translates to:
  /// **'Appointment updated!'**
  String get pediatricFinal3;

  /// No description provided for @pediatricFinal4.
  ///
  /// In en, this message translates to:
  /// **'Demo appointment request saved!'**
  String get pediatricFinal4;

  /// No description provided for @pediatricFinal5.
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Check Firebase rules.'**
  String get pediatricFinal5;

  /// No description provided for @pediatricFinal6.
  ///
  /// In en, this message translates to:
  /// **'Unable to save appointment.'**
  String get pediatricFinal6;

  /// No description provided for @pediatricFinal7.
  ///
  /// In en, this message translates to:
  /// **'Invalid appointment details.'**
  String get pediatricFinal7;

  /// No description provided for @pediatricFinal8.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get pediatricFinal8;

  /// No description provided for @pediatricFinal9.
  ///
  /// In en, this message translates to:
  /// **'Delete Appointment'**
  String get pediatricFinal9;

  /// No description provided for @pediatricFinal10.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this appointment request?'**
  String get pediatricFinal10;

  /// No description provided for @pediatricFinal11.
  ///
  /// In en, this message translates to:
  /// **'Appointment deleted!'**
  String get pediatricFinal11;

  /// No description provided for @pediatricFinal12.
  ///
  /// In en, this message translates to:
  /// **'Permission denied.'**
  String get pediatricFinal12;

  /// No description provided for @pediatricFinal13.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete appointment.'**
  String get pediatricFinal13;

  /// No description provided for @pediatricFinal14.
  ///
  /// In en, this message translates to:
  /// **'Doctor Details'**
  String get pediatricFinal14;

  /// No description provided for @pediatricFinal15.
  ///
  /// In en, this message translates to:
  /// **'Specialization'**
  String get pediatricFinal15;

  /// No description provided for @pediatricFinal16.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get pediatricFinal16;

  /// No description provided for @pediatricFinal17.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get pediatricFinal17;

  /// No description provided for @pediatricFinal18.
  ///
  /// In en, this message translates to:
  /// **'Demo profile only. Provider details are fictional.'**
  String get pediatricFinal18;

  /// No description provided for @pediatricFinal19.
  ///
  /// In en, this message translates to:
  /// **'Request Appointment'**
  String get pediatricFinal19;

  /// No description provided for @pediatricFinal20.
  ///
  /// In en, this message translates to:
  /// **'Unable to load pediatricians.'**
  String get pediatricFinal20;

  /// No description provided for @pediatricFinal21.
  ///
  /// In en, this message translates to:
  /// **'No pediatricians found.'**
  String get pediatricFinal21;

  /// No description provided for @pediatricFinal22.
  ///
  /// In en, this message translates to:
  /// **'Unable to load appointments.'**
  String get pediatricFinal22;

  /// No description provided for @pediatricFinal23.
  ///
  /// In en, this message translates to:
  /// **'Appointment History'**
  String get pediatricFinal23;

  /// No description provided for @pediatricFinal24.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get pediatricFinal24;

  /// No description provided for @pediatricFinal25.
  ///
  /// In en, this message translates to:
  /// **'Pending synchronization'**
  String get pediatricFinal25;

  /// No description provided for @pediatricFinal26.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get pediatricFinal26;

  /// No description provided for @pediatricFinal27.
  ///
  /// In en, this message translates to:
  /// **'Requested Date'**
  String get pediatricFinal27;

  /// No description provided for @pediatricFinal28.
  ///
  /// In en, this message translates to:
  /// **'Requested Time'**
  String get pediatricFinal28;

  /// No description provided for @pediatricFinal29.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get pediatricFinal29;

  /// No description provided for @pediatricFinal30.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get pediatricFinal30;

  /// No description provided for @pediatricFinal31.
  ///
  /// In en, this message translates to:
  /// **'Edit Appointment'**
  String get pediatricFinal31;

  /// No description provided for @pediatricFinal32.
  ///
  /// In en, this message translates to:
  /// **'Search doctor or location'**
  String get pediatricFinal32;

  /// No description provided for @pediatricFinal33.
  ///
  /// In en, this message translates to:
  /// **'Demo directory only. Doctor names and facilities are fictional and are not verified healthcare providers. Requests are not confirmed medical appointments. Use fictional information only.'**
  String get pediatricFinal33;

  /// No description provided for @pediatricFinal34.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid details for all fields.'**
  String get pediatricFinal34;

  /// No description provided for @pediatricFinal35.
  ///
  /// In en, this message translates to:
  /// **'Select a future appointment within one year.'**
  String get pediatricFinal35;

  /// No description provided for @pediatricFinal36.
  ///
  /// In en, this message translates to:
  /// **'Select Appointment Date'**
  String get pediatricFinal36;

  /// No description provided for @pediatricFinal37.
  ///
  /// In en, this message translates to:
  /// **'Select Appointment Time'**
  String get pediatricFinal37;

  /// No description provided for @pediatricFinal38.
  ///
  /// In en, this message translates to:
  /// **'Pediatric Medicine'**
  String get pediatricFinal38;

  /// No description provided for @pediatricFinal39.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access medicine requests.'**
  String get pediatricFinal39;

  /// No description provided for @pediatricFinal40.
  ///
  /// In en, this message translates to:
  /// **'Please shorten your request details.'**
  String get pediatricFinal40;

  /// No description provided for @pediatricFinal41.
  ///
  /// In en, this message translates to:
  /// **'Medicine request updated!'**
  String get pediatricFinal41;

  /// No description provided for @pediatricFinal42.
  ///
  /// In en, this message translates to:
  /// **'Medicine request saved to history!'**
  String get pediatricFinal42;

  /// No description provided for @pediatricFinal43.
  ///
  /// In en, this message translates to:
  /// **'Unable to save medicine request.'**
  String get pediatricFinal43;

  /// No description provided for @pediatricFinal44.
  ///
  /// In en, this message translates to:
  /// **'Delete Request'**
  String get pediatricFinal44;

  /// No description provided for @pediatricFinal45.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this medicine request?'**
  String get pediatricFinal45;

  /// No description provided for @pediatricFinal46.
  ///
  /// In en, this message translates to:
  /// **'Medicine request deleted!'**
  String get pediatricFinal46;

  /// No description provided for @pediatricFinal47.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete request.'**
  String get pediatricFinal47;

  /// No description provided for @pediatricFinal48.
  ///
  /// In en, this message translates to:
  /// **'Unable to load medicine requests.'**
  String get pediatricFinal48;

  /// No description provided for @pediatricFinal49.
  ///
  /// In en, this message translates to:
  /// **'No medicine requests saved yet.'**
  String get pediatricFinal49;

  /// No description provided for @pediatricFinal50.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get pediatricFinal50;

  /// No description provided for @pediatricFinal51.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get pediatricFinal51;

  /// No description provided for @pediatricFinal52.
  ///
  /// In en, this message translates to:
  /// **'Medicine Request'**
  String get pediatricFinal52;

  /// No description provided for @pediatricFinal53.
  ///
  /// In en, this message translates to:
  /// **'Please enter child name'**
  String get pediatricFinal53;

  /// No description provided for @pediatricFinal54.
  ///
  /// In en, this message translates to:
  /// **'Child name is too long'**
  String get pediatricFinal54;

  /// No description provided for @pediatricFinal55.
  ///
  /// In en, this message translates to:
  /// **'Medicine Name'**
  String get pediatricFinal55;

  /// No description provided for @pediatricFinal56.
  ///
  /// In en, this message translates to:
  /// **'Please enter medicine name'**
  String get pediatricFinal56;

  /// No description provided for @pediatricFinal57.
  ///
  /// In en, this message translates to:
  /// **'Medicine name is too long'**
  String get pediatricFinal57;

  /// No description provided for @pediatricFinal58.
  ///
  /// In en, this message translates to:
  /// **'Notes / Prescription Details'**
  String get pediatricFinal58;

  /// No description provided for @pediatricFinal59.
  ///
  /// In en, this message translates to:
  /// **'Enter details from an existing prescription'**
  String get pediatricFinal59;

  /// No description provided for @pediatricFinal60.
  ///
  /// In en, this message translates to:
  /// **'Notes are too long'**
  String get pediatricFinal60;

  /// No description provided for @pediatricFinal61.
  ///
  /// In en, this message translates to:
  /// **'Medicine Request History'**
  String get pediatricFinal61;

  /// No description provided for @pediatricFinal62.
  ///
  /// In en, this message translates to:
  /// **'Demo only. Requests are saved to the database but are not sent to a pharmacy or healthcare provider. Use fictional information only. Use medicines only as directed by a qualified healthcare professional.'**
  String get pediatricFinal62;

  /// No description provided for @cleanupNavRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get cleanupNavRequests;

  /// No description provided for @cleanupPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get cleanupPhone;

  /// No description provided for @cleanupPediatrician.
  ///
  /// In en, this message translates to:
  /// **'Pediatrician'**
  String get cleanupPediatrician;

  /// No description provided for @cleanupHomeVisit.
  ///
  /// In en, this message translates to:
  /// **'Home Visit'**
  String get cleanupHomeVisit;

  /// No description provided for @cleanupChildCare.
  ///
  /// In en, this message translates to:
  /// **'Child Care'**
  String get cleanupChildCare;

  /// No description provided for @cleanupSinhala.
  ///
  /// In en, this message translates to:
  /// **'Sinhala'**
  String get cleanupSinhala;

  /// No description provided for @cleanupTamil.
  ///
  /// In en, this message translates to:
  /// **'Tamil'**
  String get cleanupTamil;

  /// No description provided for @cleanupEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get cleanupEnglish;

  /// No description provided for @mergeNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services found'**
  String get mergeNoServices;

  /// No description provided for @mergeTryKeyword.
  ///
  /// In en, this message translates to:
  /// **'Try searching with another keyword.'**
  String get mergeTryKeyword;

  /// No description provided for @mergeImageError.
  ///
  /// In en, this message translates to:
  /// **'Could not select image.'**
  String get mergeImageError;

  /// No description provided for @finalMergeChildServices.
  ///
  /// In en, this message translates to:
  /// **'All Child Care Services'**
  String get finalMergeChildServices;

  /// No description provided for @finalMergeRequestSaved.
  ///
  /// In en, this message translates to:
  /// **'Demo request saved. No ambulance dispatched.'**
  String get finalMergeRequestSaved;

  /// No description provided for @finalMergeRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the request. Try again.'**
  String get finalMergeRequestFailed;

  /// No description provided for @finalMergeVehicle.
  ///
  /// In en, this message translates to:
  /// **'Ambulance'**
  String get finalMergeVehicle;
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
