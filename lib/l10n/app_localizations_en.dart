// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settings => 'Settings';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get receiveNotifications => 'Receive app notifications';

  @override
  String get privacySecurity => 'Privacy & Security';

  @override
  String get language => 'Language';

  @override
  String get aboutCareLink => 'About CareLink';

  @override
  String get privacyMessage =>
      'Your privacy and account security are important to us.\n\n• Keep your login credentials private.\n\n• Use a strong password for your account.\n\n• Always log out when using a shared device.\n\n• Be careful when sharing personal information.';

  @override
  String get close => 'Close';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get careLinkDescription =>
      'CareLink connects people with caregivers and essential care services, making care more accessible, convenient and reliable.';

  @override
  String get appVersion => 'Version 1.0.0';

  @override
  String get splashTagline => 'Healthier People\nStronger Families';

  @override
  String get splashDescription =>
      'A unified platform for adult patient care & baby/childcare services.';

  @override
  String get onboardingCareTitle => 'All the care you need\nin one place';

  @override
  String get onboardingCareDescription =>
      'Find trusted people, services and resources for you and your family.';

  @override
  String get onboardingProvidersTitle => 'Trusted care providers';

  @override
  String get onboardingProvidersDescription =>
      'Connect with caregivers, nurses, pharmacies and health services near you.';

  @override
  String get onboardingFamilyTitle => 'Care for the whole family';

  @override
  String get onboardingFamilyDescription =>
      'Manage adult care and child health services from one simple place.';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get journeyTitle => 'Choose Your Care Journey';

  @override
  String get journeyDescription =>
      'Select the service area you want to use.\nYou can switch anytime.';

  @override
  String get adultCare => 'Adult / Patient Care';

  @override
  String get adultCareDescription =>
      'Blood donation, caregivers, medicine, transport, equipment and more.';

  @override
  String get childCare => 'Baby / Child Care';

  @override
  String get childCareDescription =>
      'Childcare, pediatric services, medicine, equipment and more.';
}
