import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterEmail;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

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

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get phoneInvalid;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get emailInvalid;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// No description provided for @nameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 3 characters'**
  String get nameInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordInvalid.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordInvalid;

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

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'SignUp'**
  String get signUp;

  /// No description provided for @termsAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Agree to the Terms of Service and'**
  String get termsAndPrivacy;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsRequired.
  ///
  /// In en, this message translates to:
  /// **'You must agree to the Terms of Service and Privacy Policy'**
  String get termsRequired;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'With Sorem ... you are in the system, log in now'**
  String get welcomeMessage;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @createNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create New Account'**
  String get createNewAccount;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get language;

  /// No description provided for @theVerification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get theVerification;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code we sent to you:'**
  String get enterVerificationCode;

  /// No description provided for @receiveCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code?'**
  String get receiveCode;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @verification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHome;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookings;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @discout50.
  ///
  /// In en, this message translates to:
  /// **'50% Discount'**
  String get discout50;

  /// No description provided for @firstOrder.
  ///
  /// In en, this message translates to:
  /// **'On First Booking'**
  String get firstOrder;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @individualBooking.
  ///
  /// In en, this message translates to:
  /// **'Individual Booking'**
  String get individualBooking;

  /// No description provided for @occasions.
  ///
  /// In en, this message translates to:
  /// **'Occasions'**
  String get occasions;

  /// No description provided for @currentBooking.
  ///
  /// In en, this message translates to:
  /// **'Current Booking'**
  String get currentBooking;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'SAR'**
  String get currency;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @am.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get am;

  /// No description provided for @pm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get pm;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @addReview.
  ///
  /// In en, this message translates to:
  /// **'Add Review'**
  String get addReview;

  /// No description provided for @clientsReviews.
  ///
  /// In en, this message translates to:
  /// **'Clients Reviews'**
  String get clientsReviews;

  /// No description provided for @serviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Service Description'**
  String get serviceDescription;

  /// No description provided for @startNow.
  ///
  /// In en, this message translates to:
  /// **'Start Now'**
  String get startNow;

  /// No description provided for @searchAboutLocation.
  ///
  /// In en, this message translates to:
  /// **'Search about location'**
  String get searchAboutLocation;

  /// No description provided for @additionalLocationData.
  ///
  /// In en, this message translates to:
  /// **'Additional location data'**
  String get additionalLocationData;

  /// No description provided for @regionName.
  ///
  /// In en, this message translates to:
  /// **'Region Name'**
  String get regionName;

  /// No description provided for @houseNumber.
  ///
  /// In en, this message translates to:
  /// **'House Number'**
  String get houseNumber;

  /// No description provided for @floorNumber.
  ///
  /// In en, this message translates to:
  /// **'Floor Number'**
  String get floorNumber;

  /// No description provided for @additionalAddressDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional Address Details'**
  String get additionalAddressDetails;

  /// No description provided for @confirmLocation.
  ///
  /// In en, this message translates to:
  /// **'Confirm Location'**
  String get confirmLocation;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @bookingDetails.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetails;

  /// No description provided for @bookingStartDateTime.
  ///
  /// In en, this message translates to:
  /// **'Booking Start Date & Time'**
  String get bookingStartDateTime;

  /// No description provided for @enterBookingDate.
  ///
  /// In en, this message translates to:
  /// **'Enter Booking Date'**
  String get enterBookingDate;

  /// No description provided for @numberAndDuration.
  ///
  /// In en, this message translates to:
  /// **'Number & Duration'**
  String get numberAndDuration;

  /// No description provided for @requiredGuardsCount.
  ///
  /// In en, this message translates to:
  /// **'Number of Required Guards'**
  String get requiredGuardsCount;

  /// No description provided for @serviceDurationHours.
  ///
  /// In en, this message translates to:
  /// **'Service Duration (Hours)'**
  String get serviceDurationHours;

  /// No description provided for @minimumThreeHours.
  ///
  /// In en, this message translates to:
  /// **'(3 Hours Minimum)'**
  String get minimumThreeHours;

  /// No description provided for @additionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional Details'**
  String get additionalDetails;

  /// No description provided for @clothingType.
  ///
  /// In en, this message translates to:
  /// **'Clothing Type'**
  String get clothingType;

  /// No description provided for @formal.
  ///
  /// In en, this message translates to:
  /// **'Formal'**
  String get formal;

  /// No description provided for @fullSuit.
  ///
  /// In en, this message translates to:
  /// **'Full Suit'**
  String get fullSuit;

  /// No description provided for @casual.
  ///
  /// In en, this message translates to:
  /// **'Casual'**
  String get casual;

  /// No description provided for @requiredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Required Language'**
  String get requiredLanguage;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hasCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Do you have a coordinator?'**
  String get hasCoordinator;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @request.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm Booking'**
  String get confirmBooking;

  /// No description provided for @bookingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Booking Confirmed'**
  String get bookingConfirmed;

  /// No description provided for @viewBookingDetails.
  ///
  /// In en, this message translates to:
  /// **'View Booking Details'**
  String get viewBookingDetails;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @chooseTime.
  ///
  /// In en, this message translates to:
  /// **'Choose Time'**
  String get chooseTime;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose Date'**
  String get chooseDate;

  /// No description provided for @additionalNotes.
  ///
  /// In en, this message translates to:
  /// **'Additional Notes here...'**
  String get additionalNotes;

  /// No description provided for @pleaseCompleteAllRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all required fields'**
  String get pleaseCompleteAllRequiredFields;

  /// No description provided for @reviewDetails.
  ///
  /// In en, this message translates to:
  /// **'Review Details'**
  String get reviewDetails;

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods'**
  String get paymentMethods;

  /// No description provided for @visa.
  ///
  /// In en, this message translates to:
  /// **'Visa'**
  String get visa;

  /// No description provided for @applePay.
  ///
  /// In en, this message translates to:
  /// **'Apple Pay'**
  String get applePay;

  /// No description provided for @mada.
  ///
  /// In en, this message translates to:
  /// **'Mada'**
  String get mada;

  /// No description provided for @paymentSummary.
  ///
  /// In en, this message translates to:
  /// **'Payment Summary'**
  String get paymentSummary;

  /// No description provided for @orderValue.
  ///
  /// In en, this message translates to:
  /// **'Order Value'**
  String get orderValue;

  /// No description provided for @serviceFee.
  ///
  /// In en, this message translates to:
  /// **'Service Fee'**
  String get serviceFee;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @agreeTo.
  ///
  /// In en, this message translates to:
  /// **'Agree to'**
  String get agreeTo;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditions;

  /// No description provided for @guardsCount.
  ///
  /// In en, this message translates to:
  /// **'Guards Count'**
  String get guardsCount;

  /// No description provided for @individuals.
  ///
  /// In en, this message translates to:
  /// **'Individuals'**
  String get individuals;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @bookingSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Booking Successful'**
  String get bookingSuccessful;

  /// No description provided for @bookingConfirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your booking has been confirmed successfully.'**
  String get bookingConfirmedMessage;

  /// No description provided for @termsAndConditionsMessage.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the Terms and Conditions before confirming the booking.'**
  String get termsAndConditionsMessage;

  /// No description provided for @paymentMethodCheckingMessage.
  ///
  /// In en, this message translates to:
  /// **'Please choose the appropriate payment method.'**
  String get paymentMethodCheckingMessage;

  /// No description provided for @toHome.
  ///
  /// In en, this message translates to:
  /// **'To Home'**
  String get toHome;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track Order'**
  String get trackOrder;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @guardAccepted.
  ///
  /// In en, this message translates to:
  /// **'Guard Accepted'**
  String get guardAccepted;

  /// No description provided for @guardArrived.
  ///
  /// In en, this message translates to:
  /// **'Guard Arrived'**
  String get guardArrived;

  /// No description provided for @ended.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get ended;

  /// No description provided for @extendTime.
  ///
  /// In en, this message translates to:
  /// **'Extend Time'**
  String get extendTime;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @punctuality.
  ///
  /// In en, this message translates to:
  /// **'Punctuality'**
  String get punctuality;

  /// No description provided for @communicationStyle.
  ///
  /// In en, this message translates to:
  /// **'Communication Style'**
  String get communicationStyle;

  /// No description provided for @securityAndTrust.
  ///
  /// In en, this message translates to:
  /// **'Security and Trust'**
  String get securityAndTrust;

  /// No description provided for @overallSatisfaction.
  ///
  /// In en, this message translates to:
  /// **'Overall Satisfaction'**
  String get overallSatisfaction;

  /// No description provided for @bookingAcceptedTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking Accepted'**
  String get bookingAcceptedTitle;

  /// No description provided for @bookingAcceptedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your booking has been accepted successfully.'**
  String get bookingAcceptedSubtitle;

  /// No description provided for @bookingRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking Rejected'**
  String get bookingRejectedTitle;

  /// No description provided for @bookingRejectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unfortunately, your booking has been rejected.'**
  String get bookingRejectedSubtitle;

  /// No description provided for @paymentSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful'**
  String get paymentSuccessTitle;

  /// No description provided for @paymentSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your payment has been completed successfully.'**
  String get paymentSuccessSubtitle;

  /// No description provided for @bookingReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking Reminder'**
  String get bookingReminderTitle;

  /// No description provided for @bookingReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This is a reminder for your upcoming booking.'**
  String get bookingReminderSubtitle;

  /// No description provided for @bookingCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking Cancelled'**
  String get bookingCancelledTitle;

  /// No description provided for @bookingCancelledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your booking has been cancelled.'**
  String get bookingCancelledSubtitle;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @conversations.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get conversations;

  /// No description provided for @excellentService.
  ///
  /// In en, this message translates to:
  /// **'Excellent Service'**
  String get excellentService;

  /// No description provided for @calling.
  ///
  /// In en, this message translates to:
  /// **'Calling'**
  String get calling;

  /// No description provided for @rateSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your rating has been submitted successfully'**
  String get rateSuccessMessage;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @termsAndConditionsContent.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Soor application.\n\nBy using this application, you agree to comply with these Terms and Conditions. Please read them carefully before using our services. Your use of the application or registration constitutes full acceptance of all the terms outlined below.\n\n2. Definitions\nApplication: The Soor application, which provides personal bodyguard and security booking services.\nUser: Any person who downloads, registers for, or uses the application.\nService Provider: Any individual or company registered on the application to provide personal security services.\nAdministration: The Soor team responsible for operating and managing the application.\n\n3. Use of the Application\nUsers must be at least 18 years old to use Soor services.\nUsers must provide accurate and up-to-date information when registering.\nThe application must not be used for any illegal purpose or any activity that violates public morals.\nThe application reserves the right to suspend or delete any account that violates these Terms and Conditions.\n\n4. Services\nThe application connects customers with available bodyguard service providers based on availability and location.\nThe application acts solely as an intermediary and is not directly responsible for the actions of service providers while performing their duties.\nService providers are fully responsible for their performance, appearance, and professional conduct throughout the service period.\n\n5. Payment and Refunds\nPayments for services must be made through the approved payment methods available within the application.\nService fees or cancellation fees may apply in accordance with the application\'s policies.\nRefunds will only be issued in cases approved by the administration after reviewing the request.\n\n6. Legal Liability\nSoor is not responsible for any damages or losses resulting from the misuse of services by users or service providers.\nUsers are fully responsible for any transactions or agreements made outside the application.\n\n7. Privacy\nSoor respects users\' privacy and is committed to protecting the confidentiality of their personal data.\nFor more details, please refer to the application\'s Privacy Policy.\n\n8. Amendments to the Terms\nSoor reserves the right to modify these Terms and Conditions at any time.\nUsers will be notified of any significant changes. Continued use of the application after such changes constitutes acceptance of the updated Terms and Conditions.'**
  String get termsAndConditionsContent;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmation;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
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
