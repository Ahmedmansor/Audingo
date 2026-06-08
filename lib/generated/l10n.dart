// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class LocaleKeys {
  LocaleKeys();

  static LocaleKeys? _current;

  static LocaleKeys get current {
    assert(
      _current != null,
      'No instance of LocaleKeys was loaded. Try to initialize the LocaleKeys delegate before accessing LocaleKeys.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<LocaleKeys> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = LocaleKeys();
      LocaleKeys._current = instance;

      return instance;
    });
  }

  static LocaleKeys of(BuildContext context) {
    final instance = LocaleKeys.maybeOf(context);
    assert(
      instance != null,
      'No instance of LocaleKeys present in the widget tree. Did you add LocaleKeys.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static LocaleKeys? maybeOf(BuildContext context) {
    return Localizations.of<LocaleKeys>(context, LocaleKeys);
  }

  /// `en`
  String get _locale {
    return Intl.message('en', name: '_locale', desc: '', args: []);
  }

  /// `en`
  String get languageCode {
    return Intl.message('en', name: 'languageCode', desc: '', args: []);
  }

  /// `English`
  String get localeName {
    return Intl.message('English', name: 'localeName', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `العربية`
  String get arabic {
    return Intl.message('العربية', name: 'arabic', desc: '', args: []);
  }

  /// `Audingo`
  String get appTitle {
    return Intl.message(
      'Audingo',
      name: 'appTitle',
      desc: 'The title of the application',
      args: [],
    );
  }

  /// ` Listen By Ears`
  String get appSubtitle {
    return Intl.message(
      ' Listen By Ears',
      name: 'appSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `FAQ`
  String get faqScreenTitle {
    return Intl.message(
      'FAQ',
      name: 'faqScreenTitle',
      desc: 'The title of the screen where `FAQ` is shown',
      args: [],
    );
  }

  /// `About us`
  String get aboutUsScreenTitle {
    return Intl.message(
      'About us',
      name: 'aboutUsScreenTitle',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Continue with Apple`
  String get continueWithApple {
    return Intl.message(
      'Continue with Apple',
      name: 'continueWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Continue as a Guest`
  String get continueAsGuest {
    return Intl.message(
      'Continue as a Guest',
      name: 'continueAsGuest',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email address`
  String get signInEmailHint {
    return Intl.message(
      'Enter your email address',
      name: 'signInEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get signInEmailError {
    return Intl.message(
      'Please enter a valid email',
      name: 'signInEmailError',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get passwordTitle {
    return Intl.message('Password', name: 'passwordTitle', desc: '', args: []);
  }

  /// `Password Can't Be Empty`
  String get passwordCantBeEmpty {
    return Intl.message(
      'Password Can\'t Be Empty',
      name: 'passwordCantBeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `enter a strong password`
  String get signUpPasswordHint {
    return Intl.message(
      'enter a strong password',
      name: 'signUpPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `enter your password`
  String get loginPasswordHint {
    return Intl.message(
      'enter your password',
      name: 'loginPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobileNumber {
    return Intl.message(
      'Mobile Number',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `ex: Ahmed`
  String get firstNameFieldHint {
    return Intl.message(
      'ex: Ahmed',
      name: 'firstNameFieldHint',
      desc: '',
      args: [],
    );
  }

  /// `ex: Nabil`
  String get lastNameFieldHint {
    return Intl.message(
      'ex: Nabil',
      name: 'lastNameFieldHint',
      desc: '',
      args: [],
    );
  }

  /// `ex: 01000000000`
  String get mobileFieldHint {
    return Intl.message(
      'ex: 01000000000',
      name: 'mobileFieldHint',
      desc: '',
      args: [],
    );
  }

  /// `enter your phone number`
  String get signInMobileFieldHint {
    return Intl.message(
      'enter your phone number',
      name: 'signInMobileFieldHint',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions`
  String get termsAndCondition {
    return Intl.message(
      'Terms and Conditions',
      name: 'termsAndCondition',
      desc: '',
      args: [],
    );
  }

  /// `By continuing you agree with our `
  String get termsConfirmationTitle {
    return Intl.message(
      'By continuing you agree with our ',
      name: 'termsConfirmationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account? ',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Didn't have an account? `
  String get dontHaveAccount {
    return Intl.message(
      'Didn\'t have an account? ',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get signIn {
    return Intl.message('Sign in', name: 'signIn', desc: '', args: []);
  }

  /// `Sign up`
  String get signUp {
    return Intl.message('Sign up', name: 'signUp', desc: '', args: []);
  }

  /// `skip`
  String get skip {
    return Intl.message('skip', name: 'skip', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Finish signing up`
  String get finishSigningUp {
    return Intl.message(
      'Finish signing up',
      name: 'finishSigningUp',
      desc: '',
      args: [],
    );
  }

  /// `Forgot your password? `
  String get forgotPassword {
    return Intl.message(
      'Forgot your password? ',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get resetPassword {
    return Intl.message(
      'Reset Password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get buttonContinue {
    return Intl.message('Continue', name: 'buttonContinue', desc: '', args: []);
  }

  /// `Please enter the verification code`
  String get otpEmptyError {
    return Intl.message(
      'Please enter the verification code',
      name: 'otpEmptyError',
      desc: '',
      args: [],
    );
  }

  /// `Password should be:\n • At least 8 characters long\n • At least 1 Upper case letter\n • At least 1 Lower case letter \n • At least 1 Number`
  String get passwordCriteria {
    return Intl.message(
      'Password should be:\n • At least 8 characters long\n • At least 1 Upper case letter\n • At least 1 Lower case letter \n • At least 1 Number',
      name: 'passwordCriteria',
      desc: '',
      args: [],
    );
  }

  /// `Resend code in {time}`
  String resendOtpCodeIn(Object time) {
    return Intl.message(
      'Resend code in $time',
      name: 'resendOtpCodeIn',
      desc: '',
      args: [time],
    );
  }

  /// `Invalid code`
  String get invalidOtpCode {
    return Intl.message(
      'Invalid code',
      name: 'invalidOtpCode',
      desc: '',
      args: [],
    );
  }

  /// `Password should contain at least 1 Upper case letter`
  String get passwordUpperCaseError {
    return Intl.message(
      'Password should contain at least 1 Upper case letter',
      name: 'passwordUpperCaseError',
      desc: '',
      args: [],
    );
  }

  /// `Password should contain at least 1 Lower case letter`
  String get passwordLowerCaseError {
    return Intl.message(
      'Password should contain at least 1 Lower case letter',
      name: 'passwordLowerCaseError',
      desc: '',
      args: [],
    );
  }

  /// `We'll check if you already have an account. If not, we'll create one`
  String get continueWithEmailDescription {
    return Intl.message(
      'We\'ll check if you already have an account. If not, we\'ll create one',
      name: 'continueWithEmailDescription',
      desc: '',
      args: [],
    );
  }

  /// `Log in with your password to {email}`
  String loginScreenDescription(Object email) {
    return Intl.message(
      'Log in with your password to $email',
      name: 'loginScreenDescription',
      desc: '',
      args: [email],
    );
  }

  /// `Password should contain at least 1 number`
  String get passwordDigitError {
    return Intl.message(
      'Password should contain at least 1 number',
      name: 'passwordDigitError',
      desc: '',
      args: [],
    );
  }

  /// `Field is required`
  String get fieldIsRequired {
    return Intl.message(
      'Field is required',
      name: 'fieldIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid mobile number`
  String get mobileNumberValidation {
    return Intl.message(
      'Please enter a valid mobile number',
      name: 'mobileNumberValidation',
      desc: '',
      args: [],
    );
  }

  /// `Add Your Email`
  String get addYourEmail {
    return Intl.message(
      'Add Your Email',
      name: 'addYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Add your Date of Birth`
  String get addYourDataOfBirth {
    return Intl.message(
      'Add your Date of Birth',
      name: 'addYourDataOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `Choose your Gender`
  String get chooseYourGender {
    return Intl.message(
      'Choose your Gender',
      name: 'chooseYourGender',
      desc: '',
      args: [],
    );
  }

  /// `Choose your favorite sports`
  String get chooseYourFavoriteSports {
    return Intl.message(
      'Choose your favorite sports',
      name: 'chooseYourFavoriteSports',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get finish {
    return Intl.message('Finish', name: 'finish', desc: '', args: []);
  }

  /// `Tell us more about yourself`
  String get tellUsMoreAboutYourself {
    return Intl.message(
      'Tell us more about yourself',
      name: 'tellUsMoreAboutYourself',
      desc: '',
      args: [],
    );
  }

  /// `Invalid date format. Please use dd/MM/yyyy.`
  String get birthDateFormatError {
    return Intl.message(
      'Invalid date format. Please use dd/MM/yyyy.',
      name: 'birthDateFormatError',
      desc: '',
      args: [],
    );
  }

  /// `Select a date`
  String get selectADate {
    return Intl.message(
      'Select a date',
      name: 'selectADate',
      desc: '',
      args: [],
    );
  }

  /// `Gallery`
  String get gallery {
    return Intl.message('Gallery', name: 'gallery', desc: '', args: []);
  }

  /// `Welcome Onboard, `
  String get welcomeOnboard {
    return Intl.message(
      'Welcome Onboard, ',
      name: 'welcomeOnboard',
      desc: '',
      args: [],
    );
  }

  /// `Add a picture to help people finds you.`
  String get AddAPictureToHelpPeopleFindsYou {
    return Intl.message(
      'Add a picture to help people finds you.',
      name: 'AddAPictureToHelpPeopleFindsYou',
      desc: '',
      args: [],
    );
  }

  /// `Upload photo`
  String get uploadPhoto {
    return Intl.message(
      'Upload photo',
      name: 'uploadPhoto',
      desc: '',
      args: [],
    );
  }

  /// `Enable Location`
  String get enableLocation {
    return Intl.message(
      'Enable Location',
      name: 'enableLocation',
      desc: '',
      args: [],
    );
  }

  /// `Crop Image`
  String get cropImage {
    return Intl.message('Crop Image', name: 'cropImage', desc: '', args: []);
  }

  /// `No image selected`
  String get noImageSelected {
    return Intl.message(
      'No image selected',
      name: 'noImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `Image cropping was canceled.`
  String get imageCroppingWasCanceled {
    return Intl.message(
      'Image cropping was canceled.',
      name: 'imageCroppingWasCanceled',
      desc: '',
      args: [],
    );
  }

  /// `Image compression failed.`
  String get imageCompressionFailed {
    return Intl.message(
      'Image compression failed.',
      name: 'imageCompressionFailed',
      desc: '',
      args: [],
    );
  }

  /// `Failed to pick or process the image:`
  String get failedToPickOrProcessTheImage {
    return Intl.message(
      'Failed to pick or process the image:',
      name: 'failedToPickOrProcessTheImage',
      desc: '',
      args: [],
    );
  }

  /// `Loading....`
  String get loading {
    return Intl.message('Loading....', name: 'loading', desc: '', args: []);
  }

  /// `No image selected to upload.`
  String get noImageSelectedToUpload {
    return Intl.message(
      'No image selected to upload.',
      name: 'noImageSelectedToUpload',
      desc: '',
      args: [],
    );
  }

  /// `Upload failed:`
  String get uploadFailed {
    return Intl.message(
      'Upload failed:',
      name: 'uploadFailed',
      desc: '',
      args: [],
    );
  }

  /// `Profile picture uploaded successfully.`
  String get profilePictureUploadedSuccessfully {
    return Intl.message(
      'Profile picture uploaded successfully.',
      name: 'profilePictureUploadedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile Picture`
  String get editProfilePicture {
    return Intl.message(
      'Edit Profile Picture',
      name: 'editProfilePicture',
      desc: '',
      args: [],
    );
  }

  /// `Add Profile Picture`
  String get addProfilePicture {
    return Intl.message(
      'Add Profile Picture',
      name: 'addProfilePicture',
      desc: '',
      args: [],
    );
  }

  /// `Location Permission Permanently Denied`
  String get locationPermissionPermanentlyDenied {
    return Intl.message(
      'Location Permission Permanently Denied',
      name: 'locationPermissionPermanentlyDenied',
      desc: '',
      args: [],
    );
  }

  /// `Enable permission in settings`
  String get enablePermissionInSettings {
    return Intl.message(
      'Enable permission in settings',
      name: 'enablePermissionInSettings',
      desc: '',
      args: [],
    );
  }

  /// `Location Permission Denied`
  String get locationPermissionDenied {
    return Intl.message(
      'Location Permission Denied',
      name: 'locationPermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `Location enabled`
  String get locationEnabled {
    return Intl.message(
      'Location enabled',
      name: 'locationEnabled',
      desc: '',
      args: [],
    );
  }

  /// `Location disabled`
  String get locationDisabled {
    return Intl.message(
      'Location disabled',
      name: 'locationDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Enable location in device settings`
  String get enableLocationInDeviceSettings {
    return Intl.message(
      'Enable location in device settings',
      name: 'enableLocationInDeviceSettings',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred please try again later.`
  String get anErrorOccurredPleaseTryAgainLater {
    return Intl.message(
      'An error occurred please try again later.',
      name: 'anErrorOccurredPleaseTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `An Error In Defining Locating`
  String get anErrorInDefiningLocating {
    return Intl.message(
      'An Error In Defining Locating',
      name: 'anErrorInDefiningLocating',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Hey There!`
  String get heyThere {
    return Intl.message('Hey There!', name: 'heyThere', desc: '', args: []);
  }

  /// `Search Again`
  String get searchAgain {
    return Intl.message(
      'Search Again',
      name: 'searchAgain',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get viewAll {
    return Intl.message('View All', name: 'viewAll', desc: '', args: []);
  }

  /// `Starts from`
  String get startsFrom {
    return Intl.message('Starts from', name: 'startsFrom', desc: '', args: []);
  }

  /// `Location`
  String get location {
    return Intl.message('Location', name: 'location', desc: '', args: []);
  }

  /// `View Profile`
  String get viewProfile {
    return Intl.message(
      'View Profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `Log in or sign up to book sessions with a coach.`
  String get loginToContinue {
    return Intl.message(
      'Log in or sign up to book sessions with a coach.',
      name: 'loginToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancelLabel {
    return Intl.message('Cancel', name: 'cancelLabel', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `dd/MM/yyyy`
  String get profileAttributesBirthdayHint {
    return Intl.message(
      'dd/MM/yyyy',
      name: 'profileAttributesBirthdayHint',
      desc: '',
      args: [],
    );
  }

  /// `Male`
  String get profileGenderLabelMale {
    return Intl.message(
      'Male',
      name: 'profileGenderLabelMale',
      desc: '',
      args: [],
    );
  }

  /// `Female`
  String get profileGenderLabelFemale {
    return Intl.message(
      'Female',
      name: 'profileGenderLabelFemale',
      desc: '',
      args: [],
    );
  }

  /// `Length should be at least 8`
  String get signInPasswordErrorLength {
    return Intl.message(
      'Length should be at least 8',
      name: 'signInPasswordErrorLength',
      desc: '',
      args: [],
    );
  }

  /// `Pin code must be at least 6 characters`
  String get pinCodeError {
    return Intl.message(
      'Pin code must be at least 6 characters',
      name: 'pinCodeError',
      desc: '',
      args: [],
    );
  }

  /// `Birthdate cannot be in the future.`
  String get birthdateFutureError {
    return Intl.message(
      'Birthdate cannot be in the future.',
      name: 'birthdateFutureError',
      desc: '',
      args: [],
    );
  }

  /// `This feature is still being baked - coming soon!`
  String get unimplementedFeature {
    return Intl.message(
      'This feature is still being baked - coming soon!',
      name: 'unimplementedFeature',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests have been made. Please try again later`
  String get limitedConnectionError {
    return Intl.message(
      'Too many requests have been made. Please try again later',
      name: 'limitedConnectionError',
      desc: '',
      args: [],
    );
  }

  /// `Please check your network connection and try again`
  String get internetConnectionError {
    return Intl.message(
      'Please check your network connection and try again',
      name: 'internetConnectionError',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred.`
  String get anErrorOccurred {
    return Intl.message(
      'An error occurred.',
      name: 'anErrorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Saved Cards`
  String get savedCards {
    return Intl.message('Saved Cards', name: 'savedCards', desc: '', args: []);
  }

  /// `Account Activity`
  String get accountActivity {
    return Intl.message(
      'Account Activity',
      name: 'accountActivity',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get accountSettings {
    return Intl.message(
      'Account Settings',
      name: 'accountSettings',
      desc: '',
      args: [],
    );
  }

  /// `Edit My Account`
  String get editMyAccount {
    return Intl.message(
      'Edit My Account',
      name: 'editMyAccount',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Notification Permissions`
  String get notificationPermissions {
    return Intl.message(
      'Notification Permissions',
      name: 'notificationPermissions',
      desc: '',
      args: [],
    );
  }

  /// `FAQs & Tutorials`
  String get fAQsAndTutorials {
    return Intl.message(
      'FAQs & Tutorials',
      name: 'fAQsAndTutorials',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get termsAndConditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `App Language`
  String get appLanguage {
    return Intl.message(
      'App Language',
      name: 'appLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get logOut {
    return Intl.message('Log out', name: 'logOut', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get firstName {
    return Intl.message('First Name', name: 'firstName', desc: '', args: []);
  }

  /// `Last Name`
  String get lastName {
    return Intl.message('Last Name', name: 'lastName', desc: '', args: []);
  }

  /// `Date Of Birth`
  String get dateOfBirth {
    return Intl.message(
      'Date Of Birth',
      name: 'dateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Choose your language`
  String get chooseYourLanguage {
    return Intl.message(
      'Choose your language',
      name: 'chooseYourLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Choose language that you want to use on App`
  String get chooseLanguageThatYouWant {
    return Intl.message(
      'Choose language that you want to use on App',
      name: 'chooseLanguageThatYouWant',
      desc: '',
      args: [],
    );
  }

  /// `Ready to Head Out?`
  String get readyToHeadOut {
    return Intl.message(
      'Ready to Head Out?',
      name: 'readyToHeadOut',
      desc: '',
      args: [],
    );
  }

  /// `We'll be here when you return. See you later!`
  String get weWllBeHere {
    return Intl.message(
      'We\'ll be here when you return. See you later!',
      name: 'weWllBeHere',
      desc: '',
      args: [],
    );
  }

  /// `Password Changed Successfully!`
  String get passwordChangedSuccessfully {
    return Intl.message(
      'Password Changed Successfully!',
      name: 'passwordChangedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Your password has been updated. You can now log in securely with your new credentials.`
  String get yourPasswordHasBeenUpdated {
    return Intl.message(
      'Your password has been updated. You can now log in securely with your new credentials.',
      name: 'yourPasswordHasBeenUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Go to home`
  String get goToHome {
    return Intl.message('Go to home', name: 'goToHome', desc: '', args: []);
  }

  /// `Current Password`
  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirmNewPassword {
    return Intl.message(
      'Confirm New Password',
      name: 'confirmNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Your password must meet the following criteria:\n\n  • At least 8 characters long\n  • Include at least:\n\n      • 1 uppercase letter (A-Z)\n\n      • 1 lowercase letter (a-z)\n\n      • 1 number (0-9)\n\n      • 1 special character (e.g., !@#\$%^&*_-+=.,?/)`
  String get passwordCriteriaForChangePassword {
    return Intl.message(
      'Your password must meet the following criteria:\n\n  • At least 8 characters long\n  • Include at least:\n\n      • 1 uppercase letter (A-Z)\n\n      • 1 lowercase letter (a-z)\n\n      • 1 number (0-9)\n\n      • 1 special character (e.g., !@#\\\$%^&*_-+=.,?/)',
      name: 'passwordCriteriaForChangePassword',
      desc: '',
      args: [],
    );
  }

  /// `password must contains 1 special character`
  String get passwordSpecialCharError {
    return Intl.message(
      'password must contains 1 special character',
      name: 'passwordSpecialCharError',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get ok {
    return Intl.message('Ok', name: 'ok', desc: '', args: []);
  }

  /// `Oops`
  String get oops {
    return Intl.message('Oops', name: 'oops', desc: '', args: []);
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Search for {title}`
  String searchFor(Object title) {
    return Intl.message(
      'Search for $title',
      name: 'searchFor',
      desc: '',
      args: [title],
    );
  }

  /// `Filter with {title}`
  String filterWith(Object title) {
    return Intl.message(
      'Filter with $title',
      name: 'filterWith',
      desc: '',
      args: [title],
    );
  }

  /// `Filter by one or multiple {title} to match your interests.`
  String filterWithMultiple(Object title) {
    return Intl.message(
      'Filter by one or multiple $title to match your interests.',
      name: 'filterWithMultiple',
      desc: '',
      args: [title],
    );
  }

  /// `Filter by {title} to match your interests.`
  String filterWithSingle(Object title) {
    return Intl.message(
      'Filter by $title to match your interests.',
      name: 'filterWithSingle',
      desc: '',
      args: [title],
    );
  }

  /// `Apply`
  String get apply {
    return Intl.message('Apply', name: 'apply', desc: '', args: []);
  }

  /// `NO RESULTS FOUND`
  String get noResultsFound {
    return Intl.message(
      'NO RESULTS FOUND',
      name: 'noResultsFound',
      desc: '',
      args: [],
    );
  }

  /// `No matches found for your filters. Save this search to get notified about future results, or try searching again.`
  String get noMatchesFound {
    return Intl.message(
      'No matches found for your filters. Save this search to get notified about future results, or try searching again.',
      name: 'noMatchesFound',
      desc: '',
      args: [],
    );
  }

  /// `Save Search`
  String get saveSearch {
    return Intl.message('Save Search', name: 'saveSearch', desc: '', args: []);
  }

  /// `Clear all`
  String get clearAll {
    return Intl.message('Clear all', name: 'clearAll', desc: '', args: []);
  }

  /// `Sort`
  String get sort {
    return Intl.message('Sort', name: 'sort', desc: '', args: []);
  }

  /// `Recommended (Default)`
  String get recommendedDefault {
    return Intl.message(
      'Recommended (Default)',
      name: 'recommendedDefault',
      desc: '',
      args: [],
    );
  }

  /// `Popular`
  String get popular {
    return Intl.message('Popular', name: 'popular', desc: '', args: []);
  }

  /// `Rating (high to low)`
  String get ratingHighToLow {
    return Intl.message(
      'Rating (high to low)',
      name: 'ratingHighToLow',
      desc: '',
      args: [],
    );
  }

  /// `Price (low to high)`
  String get priceLowToHigh {
    return Intl.message(
      'Price (low to high)',
      name: 'priceLowToHigh',
      desc: '',
      args: [],
    );
  }

  /// `Price (high to low)`
  String get priceHighToLow {
    return Intl.message(
      'Price (high to low)',
      name: 'priceHighToLow',
      desc: '',
      args: [],
    );
  }

  /// `passwords don't Match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'passwords don\'t Match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `duplicate phone error`
  String get duplicatePhoneError {
    return Intl.message(
      'duplicate phone error',
      name: 'duplicatePhoneError',
      desc: '',
      args: [],
    );
  }

  /// `invalid phone error`
  String get invalidPhoneError {
    return Intl.message(
      'invalid phone error',
      name: 'invalidPhoneError',
      desc: '',
      args: [],
    );
  }

  /// `weak password error`
  String get weakPasswordError {
    return Intl.message(
      'weak password error',
      name: 'weakPasswordError',
      desc: '',
      args: [],
    );
  }

  /// `Invalid password`
  String get invalidPasswordError {
    return Intl.message(
      'Invalid password',
      name: 'invalidPasswordError',
      desc: '',
      args: [],
    );
  }

  /// `Email already Exists`
  String get emailAlreadyExistsError {
    return Intl.message(
      'Email already Exists',
      name: 'emailAlreadyExistsError',
      desc: '',
      args: [],
    );
  }

  /// `user not found error`
  String get userNotFoundError {
    return Intl.message(
      'user not found error',
      name: 'userNotFoundError',
      desc: '',
      args: [],
    );
  }

  /// `Invalid phone number or password, Please try again`
  String get InvalidPhoneNumberOrPassword {
    return Intl.message(
      'Invalid phone number or password, Please try again',
      name: 'InvalidPhoneNumberOrPassword',
      desc: '',
      args: [],
    );
  }

  /// `User already exists`
  String get userAlreadyExistsError {
    return Intl.message(
      'User already exists',
      name: 'userAlreadyExistsError',
      desc: '',
      args: [],
    );
  }

  /// `something went wrong!`
  String get unknownError {
    return Intl.message(
      'something went wrong!',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect Password`
  String get incorrectPassword {
    return Intl.message(
      'Incorrect Password',
      name: 'incorrectPassword',
      desc: '',
      args: [],
    );
  }

  /// `Account Changed Successfully`
  String get accountChangedSuccessfully {
    return Intl.message(
      'Account Changed Successfully',
      name: 'accountChangedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Missing user data`
  String get missingUserDataError {
    return Intl.message(
      'Missing user data',
      name: 'missingUserDataError',
      desc: '',
      args: [],
    );
  }

  /// `User not logged in, try to login again`
  String get userNotLoggedInError {
    return Intl.message(
      'User not logged in, try to login again',
      name: 'userNotLoggedInError',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load data`
  String get failedToLoadData {
    return Intl.message(
      'Failed to load data',
      name: 'failedToLoadData',
      desc: '',
      args: [],
    );
  }

  /// `Must start with 010, 011, 012, or 015`
  String get mobileNumberStartWithValidation {
    return Intl.message(
      'Must start with 010, 011, 012, or 015',
      name: 'mobileNumberStartWithValidation',
      desc: '',
      args: [],
    );
  }

  /// `Add coaches to your favorites list by\ntapping the heart icon. This makes it\neasy to revisit their profiles anytime!`
  String get addCoachesToYourFavoritesList {
    return Intl.message(
      'Add coaches to your favorites list by\ntapping the heart icon. This makes it\neasy to revisit their profiles anytime!',
      name: 'addCoachesToYourFavoritesList',
      desc: '',
      args: [],
    );
  }

  /// `Sports`
  String get sports {
    return Intl.message('Sports', name: 'sports', desc: '', args: []);
  }

  /// `rating`
  String get rating {
    return Intl.message('rating', name: 'rating', desc: '', args: []);
  }

  /// `Age Group`
  String get ageGroup {
    return Intl.message('Age Group', name: 'ageGroup', desc: '', args: []);
  }

  /// `Level`
  String get level {
    return Intl.message('Level', name: 'level', desc: '', args: []);
  }

  /// `Cities`
  String get cities {
    return Intl.message('Cities', name: 'cities', desc: '', args: []);
  }

  /// `Areas`
  String get areas {
    return Intl.message('Areas', name: 'areas', desc: '', args: []);
  }

  /// `Gender`
  String get gender {
    return Intl.message('Gender', name: 'gender', desc: '', args: []);
  }

  /// `EGP`
  String get egyptianPoundCurrency {
    return Intl.message(
      'EGP',
      name: 'egyptianPoundCurrency',
      desc: '',
      args: [],
    );
  }

  /// `Recommended`
  String get recommendedSortTitle {
    return Intl.message(
      'Recommended',
      name: 'recommendedSortTitle',
      desc: '',
      args: [],
    );
  }

  /// `Rating (High to Low)`
  String get ratingHighSortTitle {
    return Intl.message(
      'Rating (High to Low)',
      name: 'ratingHighSortTitle',
      desc: '',
      args: [],
    );
  }

  /// `Price (High to Low)`
  String get priceHighSortTitle {
    return Intl.message(
      'Price (High to Low)',
      name: 'priceHighSortTitle',
      desc: '',
      args: [],
    );
  }

  /// `Price (Low to High)`
  String get priceLowSortTitle {
    return Intl.message(
      'Price (Low to High)',
      name: 'priceLowSortTitle',
      desc: '',
      args: [],
    );
  }

  /// `An unexpected error occurred:`
  String get anUnexpectedErrorOccurred {
    return Intl.message(
      'An unexpected error occurred:',
      name: 'anUnexpectedErrorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Location permission not granted.`
  String get locationPermissionNotGranted {
    return Intl.message(
      'Location permission not granted.',
      name: 'locationPermissionNotGranted',
      desc: '',
      args: [],
    );
  }

  /// `Location services are disabled.`
  String get locationServicesAreDisabled {
    return Intl.message(
      'Location services are disabled.',
      name: 'locationServicesAreDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Unable to get the current location.`
  String get unableToGetTheCurrentLocation {
    return Intl.message(
      'Unable to get the current location.',
      name: 'unableToGetTheCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `User skipped enabling location.`
  String get userSkippedEnablingLocation {
    return Intl.message(
      'User skipped enabling location.',
      name: 'userSkippedEnablingLocation',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while checking location permission.`
  String get anErrorOccurredWhileCheckingLocationPermission {
    return Intl.message(
      'An error occurred while checking location permission.',
      name: 'anErrorOccurredWhileCheckingLocationPermission',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while checking location service status.`
  String get anErrorOccurredWhileCheckingLocationServiceStatus {
    return Intl.message(
      'An error occurred while checking location service status.',
      name: 'anErrorOccurredWhileCheckingLocationServiceStatus',
      desc: '',
      args: [],
    );
  }

  /// `Your choice will shape your experience — you'll sign in or sign up as a Coach or Player.`
  String get yourChoiceWillShapeYourExperience {
    return Intl.message(
      'Your choice will shape your experience — you\'ll sign in or sign up as a Coach or Player.',
      name: 'yourChoiceWillShapeYourExperience',
      desc: '',
      args: [],
    );
  }

  /// `National ID Number`
  String get nationalIDNumber {
    return Intl.message(
      'National ID Number',
      name: 'nationalIDNumber',
      desc: '',
      args: [],
    );
  }

  /// `EX:80000000000`
  String get nationalIDNumberEx {
    return Intl.message(
      'EX:80000000000',
      name: 'nationalIDNumberEx',
      desc: '',
      args: [],
    );
  }

  /// `Only Numbers`
  String get nationalIdFormatError {
    return Intl.message(
      'Only Numbers',
      name: 'nationalIdFormatError',
      desc: '',
      args: [],
    );
  }

  /// `The Length Must be 14 numbers`
  String get nationalIdLengthError {
    return Intl.message(
      'The Length Must be 14 numbers',
      name: 'nationalIdLengthError',
      desc: '',
      args: [],
    );
  }

  /// `Verify your Identity`
  String get verifyYourIdentity {
    return Intl.message(
      'Verify your Identity',
      name: 'verifyYourIdentity',
      desc: '',
      args: [],
    );
  }

  /// `To keep our community safe and trusted, we need to verify you're a real coach. Please upload a clear photo of yourself and a valid Egyptian ID. Your information will only be used for verification purposes and kept secure.`
  String get verifyYourIdentityDescription {
    return Intl.message(
      'To keep our community safe and trusted, we need to verify you\'re a real coach. Please upload a clear photo of yourself and a valid Egyptian ID. Your information will only be used for verification purposes and kept secure.',
      name: 'verifyYourIdentityDescription',
      desc: '',
      args: [],
    );
  }

  /// `Your Face`
  String get yourFace {
    return Intl.message('Your Face', name: 'yourFace', desc: '', args: []);
  }

  /// `Photo for your face`
  String get photoForYourFace {
    return Intl.message(
      'Photo for your face',
      name: 'photoForYourFace',
      desc: '',
      args: [],
    );
  }

  /// `ID Card (Front)`
  String get iDCardFront {
    return Intl.message(
      'ID Card (Front)',
      name: 'iDCardFront',
      desc: '',
      args: [],
    );
  }

  /// `Photo for your front id`
  String get photoForYourFrontId {
    return Intl.message(
      'Photo for your front id',
      name: 'photoForYourFrontId',
      desc: '',
      args: [],
    );
  }

  /// `ID Card (back)`
  String get idCardBack {
    return Intl.message(
      'ID Card (back)',
      name: 'idCardBack',
      desc: '',
      args: [],
    );
  }

  /// `Photo for your back id`
  String get photoForYourBackId {
    return Intl.message(
      'Photo for your back id',
      name: 'photoForYourBackId',
      desc: '',
      args: [],
    );
  }

  /// `Take photo`
  String get takePhoto {
    return Intl.message('Take photo', name: 'takePhoto', desc: '', args: []);
  }

  /// `Retake`
  String get retake {
    return Intl.message('Retake', name: 'retake', desc: '', args: []);
  }

  /// `upgrade`
  String get upgrade {
    return Intl.message('upgrade', name: 'upgrade', desc: '', args: []);
  }

  /// `Continue to App`
  String get continueToApp {
    return Intl.message(
      'Continue to App',
      name: 'continueToApp',
      desc: '',
      args: [],
    );
  }

  /// `Re-type Password`
  String get retypePassword {
    return Intl.message(
      'Re-type Password',
      name: 'retypePassword',
      desc: '',
      args: [],
    );
  }

  /// `Set Up Your Coaching Info`
  String get setUpYourCoachingInfo {
    return Intl.message(
      'Set Up Your Coaching Info',
      name: 'setUpYourCoachingInfo',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number Already Registered`
  String get mobileNumberAlreadyRegistered {
    return Intl.message(
      'Mobile Number Already Registered',
      name: 'mobileNumberAlreadyRegistered',
      desc: '',
      args: [],
    );
  }

  /// `This mobile number is linked to an existing account. Please log in or use a different number.`
  String get mobileNumberAlreadyRegisteredDescription {
    return Intl.message(
      'This mobile number is linked to an existing account. Please log in or use a different number.',
      name: 'mobileNumberAlreadyRegisteredDescription',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get logIn {
    return Intl.message('Log In', name: 'logIn', desc: '', args: []);
  }

  /// `Note: you can choose only {max} {filterName}`
  String maxSelectionLimit(Object max, Object filterName) {
    return Intl.message(
      'Note: you can choose only $max $filterName',
      name: 'maxSelectionLimit',
      desc: '',
      args: [max, filterName],
    );
  }

  /// `Face image selected`
  String get faceImageSelected {
    return Intl.message(
      'Face image selected',
      name: 'faceImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `Front ID image selected`
  String get frontIdImageSelected {
    return Intl.message(
      'Front ID image selected',
      name: 'frontIdImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `Back ID image selected`
  String get backIdImageSelected {
    return Intl.message(
      'Back ID image selected',
      name: 'backIdImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `Failed to submit coach info`
  String get failedToSubmitCoachSignup {
    return Intl.message(
      'Failed to submit coach info',
      name: 'failedToSubmitCoachSignup',
      desc: '',
      args: [],
    );
  }

  /// `Failed to crop image`
  String get failedToCropImage {
    return Intl.message(
      'Failed to crop image',
      name: 'failedToCropImage',
      desc: '',
      args: [],
    );
  }

  /// `Failed to compress image`
  String get failedToCompressImage {
    return Intl.message(
      'Failed to compress image',
      name: 'failedToCompressImage',
      desc: '',
      args: [],
    );
  }

  /// `Failed to pick image`
  String get failedToPickImage {
    return Intl.message(
      'Failed to pick image',
      name: 'failedToPickImage',
      desc: '',
      args: [],
    );
  }

  /// `Please fill all the fields`
  String get pleaseFillAllTheFields {
    return Intl.message(
      'Please fill all the fields',
      name: 'pleaseFillAllTheFields',
      desc: '',
      args: [],
    );
  }

  /// `Got it, let's go!`
  String get gotIt {
    return Intl.message(
      'Got it, let\'s go!',
      name: 'gotIt',
      desc: '',
      args: [],
    );
  }

  /// `You're Now a Coach!`
  String get youAreNowACoach {
    return Intl.message(
      'You\'re Now a Coach!',
      name: 'youAreNowACoach',
      desc: '',
      args: [],
    );
  }

  /// `Degree`
  String get degree {
    return Intl.message('Degree', name: 'degree', desc: '', args: []);
  }

  /// `Choose your Degree`
  String get chooseYourDegree {
    return Intl.message(
      'Choose your Degree',
      name: 'chooseYourDegree',
      desc: '',
      args: [],
    );
  }

  /// `Field of Study`
  String get fieldOfStudy {
    return Intl.message(
      'Field of Study',
      name: 'fieldOfStudy',
      desc: '',
      args: [],
    );
  }

  /// `Choose your Field of Study`
  String get chooseYourFieldOfStudy {
    return Intl.message(
      'Choose your Field of Study',
      name: 'chooseYourFieldOfStudy',
      desc: '',
      args: [],
    );
  }

  /// `Add Skills`
  String get addSkills {
    return Intl.message('Add Skills', name: 'addSkills', desc: '', args: []);
  }

  /// `EX:Patience`
  String get exPatience {
    return Intl.message('EX:Patience', name: 'exPatience', desc: '', args: []);
  }

  /// `Company, Club or Academy Name`
  String get companyClubOrAcademyName {
    return Intl.message(
      'Company, Club or Academy Name',
      name: 'companyClubOrAcademyName',
      desc: '',
      args: [],
    );
  }

  /// `Company Name`
  String get companyName {
    return Intl.message(
      'Company Name',
      name: 'companyName',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get title {
    return Intl.message('Title', name: 'title', desc: '', args: []);
  }

  /// `Employment Type`
  String get employmentType {
    return Intl.message(
      'Employment Type',
      name: 'employmentType',
      desc: '',
      args: [],
    );
  }

  /// `Choose your work industry`
  String get chooseYourWorkIndustry {
    return Intl.message(
      'Choose your work industry',
      name: 'chooseYourWorkIndustry',
      desc: '',
      args: [],
    );
  }

  /// `Tap to select position`
  String get tapToSelectPosition {
    return Intl.message(
      'Tap to select position',
      name: 'tapToSelectPosition',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get startDate {
    return Intl.message('Start Date', name: 'startDate', desc: '', args: []);
  }

  /// `DD/MM/YYYY`
  String get ddmmyyyy {
    return Intl.message('DD/MM/YYYY', name: 'ddmmyyyy', desc: '', args: []);
  }

  /// `End Date`
  String get endDate {
    return Intl.message('End Date', name: 'endDate', desc: '', args: []);
  }

  /// `I am currently working in this role`
  String get iAmCurrentlyWorkingInThisRole {
    return Intl.message(
      'I am currently working in this role',
      name: 'iAmCurrentlyWorkingInThisRole',
      desc: '',
      args: [],
    );
  }

  /// `Position`
  String get position {
    return Intl.message('Position', name: 'position', desc: '', args: []);
  }

  /// `Choose your Position`
  String get chooseYourPosition {
    return Intl.message(
      'Choose your Position',
      name: 'chooseYourPosition',
      desc: '',
      args: [],
    );
  }

  /// `Choose your role in the sports world—whether you're a player, coach, manager, or part of the support team.`
  String get chooseYourRole {
    return Intl.message(
      'Choose your role in the sports world—whether you\'re a player, coach, manager, or part of the support team.',
      name: 'chooseYourRole',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Change phone number`
  String get profileChangePhoneNumber {
    return Intl.message(
      'Change phone number',
      name: 'profileChangePhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Discard Changes`
  String get discardChanges {
    return Intl.message(
      'Discard Changes',
      name: 'discardChanges',
      desc: '',
      args: [],
    );
  }

  /// `Upload Cover Photo`
  String get uploadCoverPhoto {
    return Intl.message(
      'Upload Cover Photo',
      name: 'uploadCoverPhoto',
      desc: '',
      args: [],
    );
  }

  /// `Share Profile`
  String get shareProfile {
    return Intl.message(
      'Share Profile',
      name: 'shareProfile',
      desc: '',
      args: [],
    );
  }

  /// `Explore People`
  String get explorePeople {
    return Intl.message(
      'Explore People',
      name: 'explorePeople',
      desc: '',
      args: [],
    );
  }

  /// `Link with athletes, coaches, and professionals in the sports industry.`
  String get linkWithAthletesCoachesAndProfessionals {
    return Intl.message(
      'Link with athletes, coaches, and professionals in the sports industry.',
      name: 'linkWithAthletesCoachesAndProfessionals',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `Add your About`
  String get addYourAbout {
    return Intl.message(
      'Add your About',
      name: 'addYourAbout',
      desc: '',
      args: [],
    );
  }

  /// `Write about your experience, what brought you here, and what you're seeking in a coach or opportunities.`
  String get writeAboutYourExperience {
    return Intl.message(
      'Write about your experience, what brought you here, and what you\'re seeking in a coach or opportunities.',
      name: 'writeAboutYourExperience',
      desc: '',
      args: [],
    );
  }

  /// `Looks like your experience section is empty! Let's add your journey and make your profile shine!`
  String get looksLikeYourExperienceSectionIsEmpty {
    return Intl.message(
      'Looks like your experience section is empty! Let\'s add your journey and make your profile shine!',
      name: 'looksLikeYourExperienceSectionIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Education`
  String get education {
    return Intl.message('Education', name: 'education', desc: '', args: []);
  }

  /// `Your education section is feeling lonely! Add your studies and make your profile stand out!`
  String get yourEducationSectionIsFeelingLonely {
    return Intl.message(
      'Your education section is feeling lonely! Add your studies and make your profile stand out!',
      name: 'yourEducationSectionIsFeelingLonely',
      desc: '',
      args: [],
    );
  }

  /// `Certifications`
  String get certifications {
    return Intl.message(
      'Certifications',
      name: 'certifications',
      desc: '',
      args: [],
    );
  }

  /// `No certificates yet! Add yours to showcase your achievements.`
  String get noCertificatesYet {
    return Intl.message(
      'No certificates yet! Add yours to showcase your achievements.',
      name: 'noCertificatesYet',
      desc: '',
      args: [],
    );
  }

  /// `Skills`
  String get skills {
    return Intl.message('Skills', name: 'skills', desc: '', args: []);
  }

  /// `No skills added yet! Let's show off what you're great at!`
  String get noSkillsAddedYet {
    return Intl.message(
      'No skills added yet! Let\'s show off what you\'re great at!',
      name: 'noSkillsAddedYet',
      desc: '',
      args: [],
    );
  }

  /// `What did you like? What could be better? Your honest feedback helps coaches improve and players make the right choice!`
  String get whatDidYouLike {
    return Intl.message(
      'What did you like? What could be better? Your honest feedback helps coaches improve and players make the right choice!',
      name: 'whatDidYouLike',
      desc: '',
      args: [],
    );
  }

  /// `Link`
  String get link {
    return Intl.message('Link', name: 'link', desc: '', args: []);
  }

  /// `Linked`
  String get linked {
    return Intl.message('Linked', name: 'linked', desc: '', args: []);
  }

  /// `Delete Profile Photo`
  String get deleteProfilePhoto {
    return Intl.message(
      'Delete Profile Photo',
      name: 'deleteProfilePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure to delete profile photo?`
  String get areYouSureToDelete {
    return Intl.message(
      'Are you sure to delete profile photo?',
      name: 'areYouSureToDelete',
      desc: '',
      args: [],
    );
  }

  /// `Show All Experiences`
  String get showAllExperiences {
    return Intl.message(
      'Show All Experiences',
      name: 'showAllExperiences',
      desc: '',
      args: [],
    );
  }

  /// `Show All Education`
  String get showAllEducation {
    return Intl.message(
      'Show All Education',
      name: 'showAllEducation',
      desc: '',
      args: [],
    );
  }

  /// `Show All Certification`
  String get showAllCertificates {
    return Intl.message(
      'Show All Certification',
      name: 'showAllCertificates',
      desc: '',
      args: [],
    );
  }

  /// `Similar Coaches Profiles`
  String get similarCoachesProfiles {
    return Intl.message(
      'Similar Coaches Profiles',
      name: 'similarCoachesProfiles',
      desc: '',
      args: [],
    );
  }

  /// `Review Details`
  String get reviewDetails {
    return Intl.message(
      'Review Details',
      name: 'reviewDetails',
      desc: '',
      args: [],
    );
  }

  /// `Did the coach demonstrate strong skills and experience?`
  String get didTheCoachDemonstrate {
    return Intl.message(
      'Did the coach demonstrate strong skills and experience?',
      name: 'didTheCoachDemonstrate',
      desc: '',
      args: [],
    );
  }

  /// `Personalization`
  String get personalization {
    return Intl.message(
      'Personalization',
      name: 'personalization',
      desc: '',
      args: [],
    );
  }

  /// `Punctuality & Professionalism`
  String get punctualityAndProfessionalism {
    return Intl.message(
      'Punctuality & Professionalism',
      name: 'punctualityAndProfessionalism',
      desc: '',
      args: [],
    );
  }

  /// `Did the coach demonstrate strong skills and experience?`
  String get didTheCoachDemonstrateStrongSkills {
    return Intl.message(
      'Did the coach demonstrate strong skills and experience?',
      name: 'didTheCoachDemonstrateStrongSkills',
      desc: '',
      args: [],
    );
  }

  /// `Public Review`
  String get publicReview {
    return Intl.message(
      'Public Review',
      name: 'publicReview',
      desc: '',
      args: [],
    );
  }

  /// `Overall Experience`
  String get overallExperience {
    return Intl.message(
      'Overall Experience',
      name: 'overallExperience',
      desc: '',
      args: [],
    );
  }

  /// `Outstanding`
  String get outstanding {
    return Intl.message('Outstanding', name: 'outstanding', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `submit`
  String get submit {
    return Intl.message('submit', name: 'submit', desc: '', args: []);
  }

  /// `Delete your review`
  String get deleteYourReview {
    return Intl.message(
      'Delete your review',
      name: 'deleteYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure to delete your review?`
  String get areYouSureToDeleteYourReview {
    return Intl.message(
      'Are you sure to delete your review?',
      name: 'areYouSureToDeleteYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Show review details`
  String get showReviewDetails {
    return Intl.message(
      'Show review details',
      name: 'showReviewDetails',
      desc: '',
      args: [],
    );
  }

  /// `Tell us about your experience`
  String get tellUsAboutYourExperience {
    return Intl.message(
      'Tell us about your experience',
      name: 'tellUsAboutYourExperience',
      desc: '',
      args: [],
    );
  }

  /// `How effective was your sessions aas compared to your expectations?`
  String get howEffectiveWasYourSessionsAssComparedToYourExpectations {
    return Intl.message(
      'How effective was your sessions aas compared to your expectations?',
      name: 'howEffectiveWasYourSessionsAssComparedToYourExpectations',
      desc: '',
      args: [],
    );
  }

  /// `Choose from the list`
  String get chooseFromTheList {
    return Intl.message(
      'Choose from the list',
      name: 'chooseFromTheList',
      desc: '',
      args: [],
    );
  }

  /// `Your feedback helps coaches improve and helps other players choose the right coach.`
  String get yourFeedback {
    return Intl.message(
      'Your feedback helps coaches improve and helps other players choose the right coach.',
      name: 'yourFeedback',
      desc: '',
      args: [],
    );
  }

  /// `Your input exceeds the 200-character limit.`
  String get yourInputExceedsThe200Character {
    return Intl.message(
      'Your input exceeds the 200-character limit.',
      name: 'yourInputExceedsThe200Character',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get cont {
    return Intl.message('Continue', name: 'cont', desc: '', args: []);
  }

  /// `Take a minute to reflect on your session and share a quick review for Coach Ahmed Saied`
  String get takeAMinuteToReflectOnYourSessionAndShareAQuickReview {
    return Intl.message(
      'Take a minute to reflect on your session and share a quick review for Coach Ahmed Saied',
      name: 'takeAMinuteToReflectOnYourSessionAndShareAQuickReview',
      desc: '',
      args: [],
    );
  }

  /// `Write Review`
  String get writeReview {
    return Intl.message(
      'Write Review',
      name: 'writeReview',
      desc: '',
      args: [],
    );
  }

  /// `Reviews`
  String get reviews {
    return Intl.message('Reviews', name: 'reviews', desc: '', args: []);
  }

  /// `Your Review`
  String get yourReviews {
    return Intl.message('Your Review', name: 'yourReviews', desc: '', args: []);
  }

  /// `Sessions Content`
  String get sessionsContent {
    return Intl.message(
      'Sessions Content',
      name: 'sessionsContent',
      desc: '',
      args: [],
    );
  }

  /// `Sessions`
  String get sessions {
    return Intl.message('Sessions', name: 'sessions', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Wishlist`
  String get wishList {
    return Intl.message('Wishlist', name: 'wishList', desc: '', args: []);
  }

  /// `Bookings`
  String get bookings {
    return Intl.message('Bookings', name: 'bookings', desc: '', args: []);
  }

  /// `Edit Education`
  String get editEducation {
    return Intl.message(
      'Edit Education',
      name: 'editEducation',
      desc: '',
      args: [],
    );
  }

  /// `Add License or Certificate`
  String get addLicenseOrCertificate {
    return Intl.message(
      'Add License or Certificate',
      name: 'addLicenseOrCertificate',
      desc: '',
      args: [],
    );
  }

  /// `Edit License or Certificate`
  String get editLicenseOrCertificate {
    return Intl.message(
      'Edit License or Certificate',
      name: 'editLicenseOrCertificate',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Add Experience`
  String get failedToAddExperience {
    return Intl.message(
      'Failed To Add Experience',
      name: 'failedToAddExperience',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Edit Experience`
  String get failedToEditExperience {
    return Intl.message(
      'Failed To Edit Experience',
      name: 'failedToEditExperience',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Delete Experience`
  String get failedToDeleteExperience {
    return Intl.message(
      'Failed To Delete Experience',
      name: 'failedToDeleteExperience',
      desc: '',
      args: [],
    );
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Months`
  String get months {
    return Intl.message('Months', name: 'months', desc: '', args: []);
  }

  /// `year`
  String get year {
    return Intl.message('year', name: 'year', desc: '', args: []);
  }

  /// `years`
  String get years {
    return Intl.message('years', name: 'years', desc: '', args: []);
  }

  /// `And`
  String get and {
    return Intl.message('And', name: 'and', desc: '', args: []);
  }

  /// `Error Calculating Period`
  String get errorCalculatingPeriod {
    return Intl.message(
      'Error Calculating Period',
      name: 'errorCalculatingPeriod',
      desc: '',
      args: [],
    );
  }

  /// `Select Start Date`
  String get selectStartDate {
    return Intl.message(
      'Select Start Date',
      name: 'selectStartDate',
      desc: '',
      args: [],
    );
  }

  /// `Select End Date`
  String get selectEndDate {
    return Intl.message(
      'Select End Date',
      name: 'selectEndDate',
      desc: '',
      args: [],
    );
  }

  /// `End date must be after start date`
  String get endDateMustBeAfterStartDate {
    return Intl.message(
      'End date must be after start date',
      name: 'endDateMustBeAfterStartDate',
      desc: '',
      args: [],
    );
  }

  /// `Success!`
  String get success {
    return Intl.message('Success!', name: 'success', desc: '', args: []);
  }

  /// `Your story has been uploaded and is now live. Thank you for sharing!`
  String get YourStoryHasBeenUploaded {
    return Intl.message(
      'Your story has been uploaded and is now live. Thank you for sharing!',
      name: 'YourStoryHasBeenUploaded',
      desc: '',
      args: [],
    );
  }

  /// `Delete Experience Info`
  String get deleteExperienceTitle {
    return Intl.message(
      'Delete Experience Info',
      name: 'deleteExperienceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this experience info?`
  String get deleteExperienceSubTitle {
    return Intl.message(
      'Are you sure you want to delete this experience info?',
      name: 'deleteExperienceSubTitle',
      desc: '',
      args: [],
    );
  }

  /// `There Is No Items.`
  String get thereIsNoItems {
    return Intl.message(
      'There Is No Items.',
      name: 'thereIsNoItems',
      desc: '',
      args: [],
    );
  }

  /// `There Is NoItems Description`
  String get thereIsNoItemsDescription {
    return Intl.message(
      'There Is NoItems Description',
      name: 'thereIsNoItemsDescription',
      desc: '',
      args: [],
    );
  }

  /// `Certificate or License Name`
  String get certificateOrLicenseName {
    return Intl.message(
      'Certificate or License Name',
      name: 'certificateOrLicenseName',
      desc: '',
      args: [],
    );
  }

  /// `Issuing Organization`
  String get issuingOrganization {
    return Intl.message(
      'Issuing Organization',
      name: 'issuingOrganization',
      desc: '',
      args: [],
    );
  }

  /// `Expiration Date`
  String get expirationDate {
    return Intl.message(
      'Expiration Date',
      name: 'expirationDate',
      desc: '',
      args: [],
    );
  }

  /// `Credential ID (Optional)`
  String get credentialIDOptional {
    return Intl.message(
      'Credential ID (Optional)',
      name: 'credentialIDOptional',
      desc: '',
      args: [],
    );
  }

  /// `Credential URL (Optional)`
  String get credentialURLOptional {
    return Intl.message(
      'Credential URL (Optional)',
      name: 'credentialURLOptional',
      desc: '',
      args: [],
    );
  }

  /// `Add Certificate Photo (Optional)`
  String get addCertificatePhotoOptional {
    return Intl.message(
      'Add Certificate Photo (Optional)',
      name: 'addCertificatePhotoOptional',
      desc: '',
      args: [],
    );
  }

  /// `Add one photo for your certificate`
  String get addOnePhotoForYourCertificate {
    return Intl.message(
      'Add one photo for your certificate',
      name: 'addOnePhotoForYourCertificate',
      desc: '',
      args: [],
    );
  }

  /// `Click here to upload`
  String get ClickHereToUpload {
    return Intl.message(
      'Click here to upload',
      name: 'ClickHereToUpload',
      desc: '',
      args: [],
    );
  }

  /// `Delete certification info`
  String get deleteCertificationTitle {
    return Intl.message(
      'Delete certification info',
      name: 'deleteCertificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this certification info?`
  String get deleteCertificationSubTitle {
    return Intl.message(
      'Are you sure you want to delete this certification info?',
      name: 'deleteCertificationSubTitle',
      desc: '',
      args: [],
    );
  }

  /// `Present`
  String get present {
    return Intl.message('Present', name: 'present', desc: '', args: []);
  }

  /// `Choose your employment type`
  String get employmentTypeSubtitle {
    return Intl.message(
      'Choose your employment type',
      name: 'employmentTypeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Click here to upload`
  String get clickHereToUpload {
    return Intl.message(
      'Click here to upload',
      name: 'clickHereToUpload',
      desc: '',
      args: [],
    );
  }

  /// `Change`
  String get change {
    return Intl.message('Change', name: 'change', desc: '', args: []);
  }

  /// `show credential`
  String get showCredential {
    return Intl.message(
      'show credential',
      name: 'showCredential',
      desc: '',
      args: [],
    );
  }

  /// `invalidUrl`
  String get invalidUrl {
    return Intl.message('invalidUrl', name: 'invalidUrl', desc: '', args: []);
  }

  /// `couldn't upload image`
  String get failedToUploadImage {
    return Intl.message(
      'couldn\'t upload image',
      name: 'failedToUploadImage',
      desc: '',
      args: [],
    );
  }

  /// `Item not exists`
  String get notExists {
    return Intl.message(
      'Item not exists',
      name: 'notExists',
      desc: '',
      args: [],
    );
  }

  /// `No {items} Listed`
  String noItemsListed(Object items) {
    return Intl.message(
      'No $items Listed',
      name: 'noItemsListed',
      desc: '',
      args: [items],
    );
  }

  /// `It looks like there are no {items} listed at the moment. Create a new {items} to get started!`
  String noItemsDescription(Object items) {
    return Intl.message(
      'It looks like there are no $items listed at the moment. Create a new $items to get started!',
      name: 'noItemsDescription',
      desc: '',
      args: [items],
    );
  }

  /// `Certificates`
  String get certificates {
    return Intl.message(
      'Certificates',
      name: 'certificates',
      desc: '',
      args: [],
    );
  }

  /// `Show All Educations`
  String get showAllEducations {
    return Intl.message(
      'Show All Educations',
      name: 'showAllEducations',
      desc: '',
      args: [],
    );
  }

  /// `Add Education`
  String get addEducation {
    return Intl.message(
      'Add Education',
      name: 'addEducation',
      desc: '',
      args: [],
    );
  }

  /// `School Name`
  String get schoolName {
    return Intl.message('School Name', name: 'schoolName', desc: '', args: []);
  }

  /// `EX:Cairo University`
  String get schoolNameHint {
    return Intl.message(
      'EX:Cairo University',
      name: 'schoolNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Education Degree`
  String get educationDegree {
    return Intl.message(
      'Education Degree',
      name: 'educationDegree',
      desc: '',
      args: [],
    );
  }

  /// `EX:Bachelor’s`
  String get educationDegreeHint {
    return Intl.message(
      'EX:Bachelor’s',
      name: 'educationDegreeHint',
      desc: '',
      args: [],
    );
  }

  /// `Delete Education Info`
  String get deleteEducationTitle {
    return Intl.message(
      'Delete Education Info',
      name: 'deleteEducationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this Education info?`
  String get deleteEducationSubTitle {
    return Intl.message(
      'Are you sure you want to delete this Education info?',
      name: 'deleteEducationSubTitle',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Add Education`
  String get failedToAddEducation {
    return Intl.message(
      'Failed To Add Education',
      name: 'failedToAddEducation',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Edit Education`
  String get failedToEditEducation {
    return Intl.message(
      'Failed To Edit Education',
      name: 'failedToEditEducation',
      desc: '',
      args: [],
    );
  }

  /// `failed To Delete Education`
  String get failedToDeleteEducation {
    return Intl.message(
      'failed To Delete Education',
      name: 'failedToDeleteEducation',
      desc: '',
      args: [],
    );
  }

  /// `End Date or Expected`
  String get endDateOrExpected {
    return Intl.message(
      'End Date or Expected',
      name: 'endDateOrExpected',
      desc: '',
      args: [],
    );
  }

  /// `Edit Skills`
  String get editSkills {
    return Intl.message('Edit Skills', name: 'editSkills', desc: '', args: []);
  }

  /// `Failed To Add Skill`
  String get failedToAddSkill {
    return Intl.message(
      'Failed To Add Skill',
      name: 'failedToAddSkill',
      desc: '',
      args: [],
    );
  }

  /// `Try Again`
  String get tryAgain {
    return Intl.message('Try Again', name: 'tryAgain', desc: '', args: []);
  }

  /// `Failed To Delete Skill`
  String get failedToDeleteSkill {
    return Intl.message(
      'Failed To Delete Skill',
      name: 'failedToDeleteSkill',
      desc: '',
      args: [],
    );
  }

  /// `Personal Info`
  String get personalInfo {
    return Intl.message(
      'Personal Info',
      name: 'personalInfo',
      desc: '',
      args: [],
    );
  }

  /// `Coach Info`
  String get coachInfo {
    return Intl.message('Coach Info', name: 'coachInfo', desc: '', args: []);
  }

  /// `Contact Info`
  String get contactInfo {
    return Intl.message(
      'Contact Info',
      name: 'contactInfo',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Update Mobile`
  String get failedToUpdateMobile {
    return Intl.message(
      'Failed To Update Mobile',
      name: 'failedToUpdateMobile',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Updated Successfully`
  String get mobileUpdatedSuccessfully {
    return Intl.message(
      'Mobile Updated Successfully',
      name: 'mobileUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Update Email`
  String get failedToUpdateEmail {
    return Intl.message(
      'Failed To Update Email',
      name: 'failedToUpdateEmail',
      desc: '',
      args: [],
    );
  }

  /// `Email Updated Successfully`
  String get emailUpdatedSuccessfully {
    return Intl.message(
      'Email Updated Successfully',
      name: 'emailUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Failed To Update Age Groups`
  String get failedToUpdateAgeGroups {
    return Intl.message(
      'Failed To Update Age Groups',
      name: 'failedToUpdateAgeGroups',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Age Groups Updated Successfully`
  String get ageGroupsUpdatedSuccessfully {
    return Intl.message(
      'Age Groups Updated Successfully',
      name: 'ageGroupsUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `{sport} Coach`
  String sportCoach(Object sport) {
    return Intl.message(
      '$sport Coach',
      name: 'sportCoach',
      desc: '',
      args: [sport],
    );
  }

  /// `Classes`
  String get classes {
    return Intl.message('Classes', name: 'classes', desc: '', args: []);
  }

  /// `Class Details`
  String get classDetails {
    return Intl.message(
      'Class Details',
      name: 'classDetails',
      desc: '',
      args: [],
    );
  }

  /// `Price per Session`
  String get pricePerSession {
    return Intl.message(
      'Price per Session',
      name: 'pricePerSession',
      desc: '',
      args: [],
    );
  }

  /// `Members`
  String get members {
    return Intl.message('Members', name: 'members', desc: '', args: []);
  }

  /// `{priceOfSessions} EGP`
  String pricePerSessionEgp(Object priceOfSessions) {
    return Intl.message(
      '$priceOfSessions EGP',
      name: 'pricePerSessionEgp',
      desc: '',
      args: [priceOfSessions],
    );
  }

  /// `Group Size`
  String get groupSize {
    return Intl.message('Group Size', name: 'groupSize', desc: '', args: []);
  }

  /// `See more`
  String get seeMore {
    return Intl.message('See more', name: 'seeMore', desc: '', args: []);
  }

  /// `See less`
  String get seeLess {
    return Intl.message('See less', name: 'seeLess', desc: '', args: []);
  }

  /// `Group Type`
  String get groupType {
    return Intl.message('Group Type', name: 'groupType', desc: '', args: []);
  }

  /// `Class at {place}`
  String classAt(Object place) {
    return Intl.message(
      'Class at $place',
      name: 'classAt',
      desc: '',
      args: [place],
    );
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Players Joined`
  String get playersJoined {
    return Intl.message(
      'Players Joined',
      name: 'playersJoined',
      desc: '',
      args: [],
    );
  }

  /// `Number of Sessions`
  String get numberOfSessions {
    return Intl.message(
      'Number of Sessions',
      name: 'numberOfSessions',
      desc: '',
      args: [],
    );
  }

  /// `{numberOfSessions} Sessions`
  String numberOfSessionsInt(Object numberOfSessions) {
    return Intl.message(
      '$numberOfSessions Sessions',
      name: 'numberOfSessionsInt',
      desc: '',
      args: [numberOfSessions],
    );
  }

  /// `Class Price`
  String get classPrice {
    return Intl.message('Class Price', name: 'classPrice', desc: '', args: []);
  }

  /// `{groupSize} Members`
  String Members(Object groupSize) {
    return Intl.message(
      '$groupSize Members',
      name: 'Members',
      desc: '',
      args: [groupSize],
    );
  }

  /// `{numberOfSpots} Spots Left`
  String spotsLeft(Object numberOfSpots) {
    return Intl.message(
      '$numberOfSpots Spots Left',
      name: 'spotsLeft',
      desc: '',
      args: [numberOfSpots],
    );
  }

  /// `First Weekday`
  String get firstWeekday {
    return Intl.message(
      'First Weekday',
      name: 'firstWeekday',
      desc: '',
      args: [],
    );
  }

  /// `First Weekday Time`
  String get firstWeekdayTime {
    return Intl.message(
      'First Weekday Time',
      name: 'firstWeekdayTime',
      desc: '',
      args: [],
    );
  }

  /// `Second Weekday`
  String get secondWeekday {
    return Intl.message(
      'Second Weekday',
      name: 'secondWeekday',
      desc: '',
      args: [],
    );
  }

  /// `Second Weekday Time`
  String get secondWeekdayTime {
    return Intl.message(
      'Second Weekday Time',
      name: 'secondWeekdayTime',
      desc: '',
      args: [],
    );
  }

  /// `Open on map`
  String get openOnMap {
    return Intl.message('Open on map', name: 'openOnMap', desc: '', args: []);
  }

  /// `{priceOfSessions} EGP`
  String priceOfSessions(Object priceOfSessions) {
    return Intl.message(
      '$priceOfSessions EGP',
      name: 'priceOfSessions',
      desc: '',
      args: [priceOfSessions],
    );
  }

  /// `Venue Photos`
  String get venuePhotos {
    return Intl.message(
      'Venue Photos',
      name: 'venuePhotos',
      desc: '',
      args: [],
    );
  }

  /// `Cancel This Class?`
  String get cancelThisClass {
    return Intl.message(
      'Cancel This Class?',
      name: 'cancelThisClass',
      desc: '',
      args: [],
    );
  }

  /// `This class has no players enrolled.\nAre you sure you want to cancel it?`
  String get cancelThisClassSubTitle {
    return Intl.message(
      'This class has no players enrolled.\nAre you sure you want to cancel it?',
      name: 'cancelThisClassSubTitle',
      desc: '',
      args: [],
    );
  }

  /// `Keep Class`
  String get keepClass {
    return Intl.message('Keep Class', name: 'keepClass', desc: '', args: []);
  }

  /// `Cancel Class`
  String get cancelClass {
    return Intl.message(
      'Cancel Class',
      name: 'cancelClass',
      desc: '',
      args: [],
    );
  }

  /// `Unable to Cancel`
  String get unableToCancel {
    return Intl.message(
      'Unable to Cancel',
      name: 'unableToCancel',
      desc: '',
      args: [],
    );
  }

  /// `This class has one or more players enrolled, so it cannot be canceled directly.\n To cancel this class, please contact the Linker Team on WhatsApp for assistance.`
  String get unableToCancelSubTitle {
    return Intl.message(
      'This class has one or more players enrolled, so it cannot be canceled directly.\n To cancel this class, please contact the Linker Team on WhatsApp for assistance.',
      name: 'unableToCancelSubTitle',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Contact Linker`
  String get contactLinker {
    return Intl.message(
      'Contact Linker',
      name: 'contactLinker',
      desc: '',
      args: [],
    );
  }

  /// `Create Class`
  String get createClass {
    return Intl.message(
      'Create Class',
      name: 'createClass',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get paymentMethod {
    return Intl.message(
      'Payment Method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Booking Type`
  String get bookingType {
    return Intl.message(
      'Booking Type',
      name: 'bookingType',
      desc: '',
      args: [],
    );
  }

  /// `Joined at {joinedDate}`
  String joinedAt(Object joinedDate) {
    return Intl.message(
      'Joined at $joinedDate',
      name: 'joinedAt',
      desc: '',
      args: [joinedDate],
    );
  }

  /// `{numberOfSpotsLeft} Spots left`
  String numberOfSpotsLeft(Object numberOfSpotsLeft) {
    return Intl.message(
      '$numberOfSpotsLeft Spots left',
      name: 'numberOfSpotsLeft',
      desc: '',
      args: [numberOfSpotsLeft],
    );
  }

  /// `Tap to select level`
  String get tapToSelectLevel {
    return Intl.message(
      'Tap to select level',
      name: 'tapToSelectLevel',
      desc: '',
      args: [],
    );
  }

  /// `Please enter class price`
  String get pleaseEnterClassPrice {
    return Intl.message(
      'Please enter class price',
      name: 'pleaseEnterClassPrice',
      desc: '',
      args: [],
    );
  }

  /// `Please select start date`
  String get pleaseSelectStartDate {
    return Intl.message(
      'Please select start date',
      name: 'pleaseSelectStartDate',
      desc: '',
      args: [],
    );
  }

  /// `EGP`
  String get egp {
    return Intl.message('EGP', name: 'egp', desc: '', args: []);
  }

  /// `Weekday`
  String get weekday {
    return Intl.message('Weekday', name: 'weekday', desc: '', args: []);
  }

  /// `Day {number}`
  String dayNumber(Object number) {
    return Intl.message(
      'Day $number',
      name: 'dayNumber',
      desc: '',
      args: [number],
    );
  }

  /// `Select the player level you specialize in. This helps you connect with players whose skill level matches your training expertise in the class.`
  String get playersLevelSubtitle {
    return Intl.message(
      'Select the player level you specialize in. This helps you connect with players whose skill level matches your training expertise in the class.',
      name: 'playersLevelSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Select the player age group and type you want to train. Sessions will be shown to matching players only.`
  String get ageGroupSubtitle {
    return Intl.message(
      'Select the player age group and type you want to train. Sessions will be shown to matching players only.',
      name: 'ageGroupSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Select the day 1 you will train players during this class per week.`
  String get weekdaySubtitle {
    return Intl.message(
      'Select the day 1 you will train players during this class per week.',
      name: 'weekdaySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Session Start Time`
  String get sessionStartTime {
    return Intl.message(
      'Session Start Time',
      name: 'sessionStartTime',
      desc: '',
      args: [],
    );
  }

  /// `Set the start time for training session in this class.`
  String get sessionStartTimeSubtitle {
    return Intl.message(
      'Set the start time for training session in this class.',
      name: 'sessionStartTimeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Please select group type first`
  String get pleaseSelectGroupType {
    return Intl.message(
      'Please select group type first',
      name: 'pleaseSelectGroupType',
      desc: '',
      args: [],
    );
  }

  /// `EX: 8PM`
  String get timeExample {
    return Intl.message('EX: 8PM', name: 'timeExample', desc: '', args: []);
  }

  /// `End time (not editable)`
  String get endTimeNotEditable {
    return Intl.message(
      'End time (not editable)',
      name: 'endTimeNotEditable',
      desc: '',
      args: [],
    );
  }

  /// `Venue Info`
  String get venueInfo {
    return Intl.message('Venue Info', name: 'venueInfo', desc: '', args: []);
  }

  /// `Venue Name`
  String get venueName {
    return Intl.message('Venue Name', name: 'venueName', desc: '', args: []);
  }

  /// `Venue Location Link (Google map)`
  String get venueLocationLink {
    return Intl.message(
      'Venue Location Link (Google map)',
      name: 'venueLocationLink',
      desc: '',
      args: [],
    );
  }

  /// `https://maps.app.goo.gl/your place`
  String get venueLocationLinkHint {
    return Intl.message(
      'https://maps.app.goo.gl/your place',
      name: 'venueLocationLinkHint',
      desc: '',
      args: [],
    );
  }

  /// `Add Venue Photos`
  String get addVenuePhotos {
    return Intl.message(
      'Add Venue Photos',
      name: 'addVenuePhotos',
      desc: '',
      args: [],
    );
  }

  /// `Add Photo`
  String get addPhoto {
    return Intl.message('Add Photo', name: 'addPhoto', desc: '', args: []);
  }

  /// `Please select city first`
  String get pleaseSelectCityFirst {
    return Intl.message(
      'Please select city first',
      name: 'pleaseSelectCityFirst',
      desc: '',
      args: [],
    );
  }

  /// `Please select city and area`
  String get pleaseSelectCityAndArea {
    return Intl.message(
      'Please select city and area',
      name: 'pleaseSelectCityAndArea',
      desc: '',
      args: [],
    );
  }

  /// `No areas available for selected city`
  String get noAreasAvailableForSelectedCity {
    return Intl.message(
      'No areas available for selected city',
      name: 'noAreasAvailableForSelectedCity',
      desc: '',
      args: [],
    );
  }

  /// `Please put valid link for google map`
  String get pleaseEnterValidMapLink {
    return Intl.message(
      'Please put valid link for google map',
      name: 'pleaseEnterValidMapLink',
      desc: '',
      args: [],
    );
  }

  /// `Area`
  String get area {
    return Intl.message('Area', name: 'area', desc: '', args: []);
  }

  /// `Please add venue photos`
  String get pleaseAddVenuePhotos {
    return Intl.message(
      'Please add venue photos',
      name: 'pleaseAddVenuePhotos',
      desc: '',
      args: [],
    );
  }

  /// `EX: Cairo`
  String get cityHint {
    return Intl.message('EX: Cairo', name: 'cityHint', desc: '', args: []);
  }

  /// `EX: Zamalek`
  String get areaHint {
    return Intl.message('EX: Zamalek', name: 'areaHint', desc: '', args: []);
  }

  /// `User not found`
  String get userNotFound {
    return Intl.message(
      'User not found',
      name: 'userNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Failed to create venue`
  String get failedToCreateVenue {
    return Intl.message(
      'Failed to create venue',
      name: 'failedToCreateVenue',
      desc: '',
      args: [],
    );
  }

  /// `Failed to create class`
  String get failedToCreateClass {
    return Intl.message(
      'Failed to create class',
      name: 'failedToCreateClass',
      desc: '',
      args: [],
    );
  }

  /// `Please enter all fields`
  String get enterAllFields {
    return Intl.message(
      'Please enter all fields',
      name: 'enterAllFields',
      desc: '',
      args: [],
    );
  }

  /// `Compression failed for file`
  String get compressionFailed {
    return Intl.message(
      'Compression failed for file',
      name: 'compressionFailed',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions for Coaches`
  String get termsAndConditionsForCoaches {
    return Intl.message(
      'Terms & Conditions for Coaches',
      name: 'termsAndConditionsForCoaches',
      desc: '',
      args: [],
    );
  }

  /// `By Continuing and clicking I Accept & Finish you agree to our Terms & Conditions`
  String get termsAcceptanceText {
    return Intl.message(
      'By Continuing and clicking I Accept & Finish you agree to our Terms & Conditions',
      name: 'termsAcceptanceText',
      desc: '',
      args: [],
    );
  }

  /// `I Accept & Finish`
  String get acceptAndFinish {
    return Intl.message(
      'I Accept & Finish',
      name: 'acceptAndFinish',
      desc: '',
      args: [],
    );
  }

  /// `Existing Class Schedule`
  String get existingClassSchedule {
    return Intl.message(
      'Existing Class Schedule',
      name: 'existingClassSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Existing Class`
  String get existingClass {
    return Intl.message(
      'Existing Class',
      name: 'existingClass',
      desc: '',
      args: [],
    );
  }

  /// `Conflict Days`
  String get conflictDays {
    return Intl.message(
      'Conflict Days',
      name: 'conflictDays',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message('Start', name: 'start', desc: '', args: []);
  }

  /// `End`
  String get end {
    return Intl.message('End', name: 'end', desc: '', args: []);
  }

  /// `Last Update: {time}`
  String lastUpdate(Object time) {
    return Intl.message(
      'Last Update: $time',
      name: 'lastUpdate',
      desc: '',
      args: [time],
    );
  }

  /// `Class Listed Successfully!`
  String get classListedSuccessfully {
    return Intl.message(
      'Class Listed Successfully!',
      name: 'classListedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Your class has been listed successfully. You can view all your session details from your profile. We'll also notify you whenever someone joins your class!`
  String get classListedSuccessfullyDescription {
    return Intl.message(
      'Your class has been listed successfully. You can view all your session details from your profile. We\'ll also notify you whenever someone joins your class!',
      name: 'classListedSuccessfullyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Go to Home Page`
  String get gotoHomePage {
    return Intl.message(
      'Go to Home Page',
      name: 'gotoHomePage',
      desc: '',
      args: [],
    );
  }

  /// `Failed to delete class`
  String get failedToDeleteClass {
    return Intl.message(
      'Failed to delete class',
      name: 'failedToDeleteClass',
      desc: '',
      args: [],
    );
  }

  /// `Please select at least one age group`
  String get pleaseSelectAtLeastOneAgeGroup {
    return Intl.message(
      'Please select at least one age group',
      name: 'pleaseSelectAtLeastOneAgeGroup',
      desc: '',
      args: [],
    );
  }

  /// `Required Age Groups`
  String get requiredAgeGroups {
    return Intl.message(
      'Required Age Groups',
      name: 'requiredAgeGroups',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully`
  String get profileUpdatedSuccessfully {
    return Intl.message(
      'Profile updated successfully',
      name: 'profileUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please check your internet connection and try again later`
  String get somethingWentWrongCheckYourInternetConnection {
    return Intl.message(
      'Something went wrong. Please check your internet connection and try again later',
      name: 'somethingWentWrongCheckYourInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Please put valid link for google map`
  String get invalidGoogleMapLink {
    return Intl.message(
      'Please put valid link for google map',
      name: 'invalidGoogleMapLink',
      desc: '',
      args: [],
    );
  }

  /// `User Id Not Found`
  String get userIdNotFound {
    return Intl.message(
      'User Id Not Found',
      name: 'userIdNotFound',
      desc: '',
      args: [],
    );
  }

  /// `6-digit code`
  String get sixDigitCode {
    return Intl.message(
      '6-digit code',
      name: 'sixDigitCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the code we’ve sent to your phone number via SMS: +{mobileNumber}.`
  String pleaseEnterTheCodeSentSms(Object mobileNumber) {
    return Intl.message(
      'Please enter the code we’ve sent to your phone number via SMS: +$mobileNumber.',
      name: 'pleaseEnterTheCodeSentSms',
      desc: '',
      args: [mobileNumber],
    );
  }

  /// `Verification`
  String get verification {
    return Intl.message(
      'Verification',
      name: 'verification',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resend {
    return Intl.message('Resend', name: 'resend', desc: '', args: []);
  }

  /// `Did’t get the code?`
  String get didNotGetCode {
    return Intl.message(
      'Did’t get the code?',
      name: 'didNotGetCode',
      desc: '',
      args: [],
    );
  }

  /// `Didn't Receive Code Resend In`
  String get didNotReceiveCode {
    return Intl.message(
      'Didn\'t Receive Code Resend In',
      name: 'didNotReceiveCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter your number`
  String get enterYourNumber {
    return Intl.message(
      'Enter your number',
      name: 'enterYourNumber',
      desc: '',
      args: [],
    );
  }

  /// `Hint Enter Password`
  String get hintEnterPassword {
    return Intl.message(
      'Hint Enter Password',
      name: 'hintEnterPassword',
      desc: '',
      args: [],
    );
  }

  /// `Code Sent`
  String get codeSent {
    return Intl.message('Code Sent', name: 'codeSent', desc: '', args: []);
  }

  /// `Mobile Verification`
  String get mobileVerification {
    return Intl.message(
      'Mobile Verification',
      name: 'mobileVerification',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get buttonVerify {
    return Intl.message('Verify', name: 'buttonVerify', desc: '', args: []);
  }

  /// `Failed to reset password`
  String get failedToResetPassword {
    return Intl.message(
      'Failed to reset password',
      name: 'failedToResetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password has been reset successfully`
  String get passwordHasBeenResetSuccessfully {
    return Intl.message(
      'Password has been reset successfully',
      name: 'passwordHasBeenResetSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `A few minutes ago`
  String get aFewMinutesAgo {
    return Intl.message(
      'A few minutes ago',
      name: 'aFewMinutesAgo',
      desc: '',
      args: [],
    );
  }

  /// `{minutes} minutes ago`
  String minutesAgo(Object minutes) {
    return Intl.message(
      '$minutes minutes ago',
      name: 'minutesAgo',
      desc: '',
      args: [minutes],
    );
  }

  /// `{hours} hours ago`
  String hoursAgo(Object hours) {
    return Intl.message(
      '$hours hours ago',
      name: 'hoursAgo',
      desc: '',
      args: [hours],
    );
  }

  /// `{days} days ago`
  String daysAgo(Object days) {
    return Intl.message(
      '$days days ago',
      name: 'daysAgo',
      desc: '',
      args: [days],
    );
  }

  /// `Book Session`
  String get bookSession {
    return Intl.message(
      'Book Session',
      name: 'bookSession',
      desc: '',
      args: [],
    );
  }

  /// `Book Class`
  String get bookClass {
    return Intl.message('Book Class', name: 'bookClass', desc: '', args: []);
  }

  /// `Failed to fetch home classes from server`
  String get failedToFetchHomeClasses {
    return Intl.message(
      'Failed to fetch home classes from server',
      name: 'failedToFetchHomeClasses',
      desc: '',
      args: [],
    );
  }

  /// `Your Contact Number`
  String get yourContactNumber {
    return Intl.message(
      'Your Contact Number',
      name: 'yourContactNumber',
      desc: '',
      args: [],
    );
  }

  /// `Payment Summary`
  String get paymentSummary {
    return Intl.message(
      'Payment Summary',
      name: 'paymentSummary',
      desc: '',
      args: [],
    );
  }

  /// `Cash`
  String get cash {
    return Intl.message('Cash', name: 'cash', desc: '', args: []);
  }

  /// `Credit/ Debit Card`
  String get creditDebitCard {
    return Intl.message(
      'Credit/ Debit Card',
      name: 'creditDebitCard',
      desc: '',
      args: [],
    );
  }

  /// `Apple Pay`
  String get applePay {
    return Intl.message('Apple Pay', name: 'applePay', desc: '', args: []);
  }

  /// `Coming Soon`
  String get comingSoon {
    return Intl.message('Coming Soon', name: 'comingSoon', desc: '', args: []);
  }

  /// `Service Fee`
  String get serviceFee {
    return Intl.message('Service Fee', name: 'serviceFee', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Ex:25`
  String get hintAge {
    return Intl.message('Ex:25', name: 'hintAge', desc: '', args: []);
  }

  /// `{total} EGP`
  String totalPrice(Object total) {
    return Intl.message(
      '$total EGP',
      name: 'totalPrice',
      desc: '',
      args: [total],
    );
  }

  /// `No Data Found`
  String get noDataFound {
    return Intl.message(
      'No Data Found',
      name: 'noDataFound',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Age`
  String get invalidAge {
    return Intl.message('Invalid Age', name: 'invalidAge', desc: '', args: []);
  }

  /// `Age Out Of Range`
  String get ageOutOfRange {
    return Intl.message(
      'Age Out Of Range',
      name: 'ageOutOfRange',
      desc: '',
      args: [],
    );
  }

  /// `Log in / Sign up`
  String get loginSignUp {
    return Intl.message(
      'Log in / Sign up',
      name: 'loginSignUp',
      desc: '',
      args: [],
    );
  }

  /// `Hello {name}`
  String hello(Object name) {
    return Intl.message('Hello $name', name: 'hello', desc: '', args: [name]);
  }

  /// `Need Help? We're Here for You`
  String get NeedHelpWeAreHereForYou {
    return Intl.message(
      'Need Help? We\'re Here for You',
      name: 'NeedHelpWeAreHereForYou',
      desc: '',
      args: [],
    );
  }

  /// `If you have any concerns, questions, or issues, our support team is ready to assist you.`
  String get ifYouHaveAnyConcerns {
    return Intl.message(
      'If you have any concerns, questions, or issues, our support team is ready to assist you.',
      name: 'ifYouHaveAnyConcerns',
      desc: '',
      args: [],
    );
  }

  /// `Contact Support`
  String get contactSupport {
    return Intl.message(
      'Contact Support',
      name: 'contactSupport',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't Open Whatsapp :(`
  String get couldNotOpenWhatsapp {
    return Intl.message(
      'Couldn\'t Open Whatsapp :(',
      name: 'couldNotOpenWhatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load session slots. Please try again.`
  String get failedToLoadSessionSlots {
    return Intl.message(
      'Failed to load session slots. Please try again.',
      name: 'failedToLoadSessionSlots',
      desc: '',
      args: [],
    );
  }

  /// `{amount} EGP`
  String amount(Object amount) {
    return Intl.message(
      '$amount EGP',
      name: 'amount',
      desc: '',
      args: [amount],
    );
  }

  /// `Weekdays`
  String get weekdays {
    return Intl.message('Weekdays', name: 'weekdays', desc: '', args: []);
  }

  /// `paid`
  String get paid {
    return Intl.message('paid', name: 'paid', desc: '', args: []);
  }

  /// `notPaid`
  String get notPaid {
    return Intl.message('notPaid', name: 'notPaid', desc: '', args: []);
  }

  /// `attended`
  String get attended {
    return Intl.message('attended', name: 'attended', desc: '', args: []);
  }

  /// `active`
  String get active {
    return Intl.message('active', name: 'active', desc: '', args: []);
  }

  /// `canceled`
  String get canceled {
    return Intl.message('canceled', name: 'canceled', desc: '', args: []);
  }

  /// `fawry`
  String get fawry {
    return Intl.message('fawry', name: 'fawry', desc: '', args: []);
  }

  /// `Reset Filters`
  String get resetFilters {
    return Intl.message(
      'Reset Filters',
      name: 'resetFilters',
      desc: '',
      args: [],
    );
  }

  /// `No matches found for your filters. Try searching again.`
  String get noMatchesFoundForYourFilters {
    return Intl.message(
      'No matches found for your filters. Try searching again.',
      name: 'noMatchesFoundForYourFilters',
      desc: '',
      args: [],
    );
  }

  /// `Filters`
  String get filters {
    return Intl.message('Filters', name: 'filters', desc: '', args: []);
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `An error occurred while loading data. Please try again.`
  String get anErrorOccurredWhileLoadingData {
    return Intl.message(
      'An error occurred while loading data. Please try again.',
      name: 'anErrorOccurredWhileLoadingData',
      desc: '',
      args: [],
    );
  }

  /// `Choose Cities To Filter`
  String get chooseCitiesToFilter {
    return Intl.message(
      'Choose Cities To Filter',
      name: 'chooseCitiesToFilter',
      desc: '',
      args: [],
    );
  }

  /// `Choose Areas To Filter`
  String get chooseAreasToFilter {
    return Intl.message(
      'Choose Areas To Filter',
      name: 'chooseAreasToFilter',
      desc: '',
      args: [],
    );
  }

  /// `Hint`
  String get hint {
    return Intl.message('Hint', name: 'hint', desc: '', args: []);
  }

  /// `Show Answer`
  String get showAnswer {
    return Intl.message('Show Answer', name: 'showAnswer', desc: '', args: []);
  }

  /// `Answer`
  String get answer {
    return Intl.message('Answer', name: 'answer', desc: '', args: []);
  }

  /// `Question {currentQuestion} of {length}`
  String questionOfLength(Object currentQuestion, Object length) {
    return Intl.message(
      'Question $currentQuestion of $length',
      name: 'questionOfLength',
      desc: '',
      args: [currentQuestion, length],
    );
  }

  /// `Question not available`
  String get questionNotAvailable {
    return Intl.message(
      'Question not available',
      name: 'questionNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Start Quiz`
  String get startQuiz {
    return Intl.message('Start Quiz', name: 'startQuiz', desc: '', args: []);
  }

  /// `Please Select 3 Words at Least`
  String get pleaseSelectThreeWordsAtLeast {
    return Intl.message(
      'Please Select 3 Words at Least',
      name: 'pleaseSelectThreeWordsAtLeast',
      desc: '',
      args: [],
    );
  }

  /// `Listen`
  String get listen {
    return Intl.message('Listen', name: 'listen', desc: '', args: []);
  }

  /// `Congratulations!`
  String get congratulations {
    return Intl.message(
      'Congratulations!',
      name: 'congratulations',
      desc: '',
      args: [],
    );
  }

  /// `🎉 Quiz Completed! 🎉`
  String get quizCompleted {
    return Intl.message(
      '🎉 Quiz Completed! 🎉',
      name: 'quizCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message('Dark Mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Select Voice`
  String get selectVoice {
    return Intl.message(
      'Select Voice',
      name: 'selectVoice',
      desc: '',
      args: [],
    );
  }

  /// `Voices`
  String get voices {
    return Intl.message('Voices', name: 'voices', desc: '', args: []);
  }

  /// `Increase`
  String get increase {
    return Intl.message('Increase', name: 'increase', desc: '', args: []);
  }

  /// `Decrease`
  String get decrease {
    return Intl.message('Decrease', name: 'decrease', desc: '', args: []);
  }

  /// `DefaultText`
  String get defaultText {
    return Intl.message('DefaultText', name: 'defaultText', desc: '', args: []);
  }

  /// `Font Size {fontSize}`
  String fontSize(Object fontSize) {
    return Intl.message(
      'Font Size $fontSize',
      name: 'fontSize',
      desc: '',
      args: [fontSize],
    );
  }

  /// `Examples:`
  String get examples {
    return Intl.message('Examples:', name: 'examples', desc: '', args: []);
  }

  /// `Error loading subtitles`
  String get errorLoadingSubtitles {
    return Intl.message(
      'Error loading subtitles',
      name: 'errorLoadingSubtitles',
      desc: '',
      args: [],
    );
  }

  /// ` Retry`
  String get retry {
    return Intl.message(' Retry', name: 'retry', desc: '', args: []);
  }

  /// `Choose your level for {category}`
  String chooseYourLevelForCategory(Object category) {
    return Intl.message(
      'Choose your level for $category',
      name: 'chooseYourLevelForCategory',
      desc: '',
      args: [category],
    );
  }

  /// `Select Level`
  String get selectLevel {
    return Intl.message(
      'Select Level',
      name: 'selectLevel',
      desc: '',
      args: [],
    );
  }

  /// `No items found for {category} at level {levelTag}`
  String noItemsFound(Object category, Object levelTag) {
    return Intl.message(
      'No items found for $category at level $levelTag',
      name: 'noItemsFound',
      desc: '',
      args: [category, levelTag],
    );
  }

  /// `Error loading content`
  String get errorLoadingContent {
    return Intl.message(
      'Error loading content',
      name: 'errorLoadingContent',
      desc: '',
      args: [],
    );
  }

  /// `All Songs`
  String get allSongs {
    return Intl.message('All Songs', name: 'allSongs', desc: '', args: []);
  }

  /// `No songs available`
  String get noSongsAvailable {
    return Intl.message(
      'No songs available',
      name: 'noSongsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Discover`
  String get discover {
    return Intl.message('Discover', name: 'discover', desc: '', args: []);
  }

  /// `Learn with Music 🎵`
  String get learnWithMusic {
    return Intl.message(
      'Learn with Music 🎵',
      name: 'learnWithMusic',
      desc: '',
      args: [],
    );
  }

  /// `Error loading education items`
  String get errorLoadingEducationItems {
    return Intl.message(
      'Error loading education items',
      name: 'errorLoadingEducationItems',
      desc: '',
      args: [],
    );
  }

  /// `Listening Time`
  String get listeningTime {
    return Intl.message(
      'Listening Time',
      name: 'listeningTime',
      desc: '',
      args: [],
    );
  }

  /// `Practice your listening skills with audio content`
  String get practiceYourListeningSkillsWithAudioContent {
    return Intl.message(
      'Practice your listening skills with audio content',
      name: 'practiceYourListeningSkillsWithAudioContent',
      desc: '',
      args: [],
    );
  }

  /// `No internet`
  String get noInternet {
    return Intl.message('No internet', name: 'noInternet', desc: '', args: []);
  }

  /// `Back online`
  String get backOnline {
    return Intl.message('Back online', name: 'backOnline', desc: '', args: []);
  }

  /// `No sections available`
  String get noSectionsAvailable {
    return Intl.message(
      'No sections available',
      name: 'noSectionsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `No audio available for {section}`
  String noAudioAvailable(String section) {
    return Intl.message(
      'No audio available for $section',
      name: 'noAudioAvailable',
      desc: 'Error message when audio is not available for a section',
      args: [section],
    );
  }

  /// `Error loading AJ episodes`
  String get errorLoadingAjEpisodes {
    return Intl.message(
      'Error loading AJ episodes',
      name: 'errorLoadingAjEpisodes',
      desc: '',
      args: [],
    );
  }

  /// `No AJ Hoge episodes available`
  String get noAjEpisodesAvailable {
    return Intl.message(
      'No AJ Hoge episodes available',
      name: 'noAjEpisodesAvailable',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<LocaleKeys> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<LocaleKeys> load(Locale locale) => LocaleKeys.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
