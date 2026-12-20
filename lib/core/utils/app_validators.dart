import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../enums/clothing_type_enum.dart';
import '../enums/language_enum.dart';
import '../extensions/localization_extension.dart';
import '../routes/routes_names.dart';

class AppValidators {
  static String? validatePhone(
    String? value,
    String requiredMessage,
    String invalidMessage,
  ) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
    }

    // Example: international phone number, 7–15 digits
    final phone = value.replaceAll(RegExp(r'[\s-]'), '');

    if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(phone)) {
      return invalidMessage;
    }

    return null;
  }

  static String? validateEmail(
    String? value,
    String requiredMessage,
    String invalidMessage,
  ) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
    }

    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

    if (!emailRegex.hasMatch(value.trim())) {
      return invalidMessage;
    }

    return null;
  }

  static String? validateName(String? value, String requiredMessage) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
    }

    if (value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }

    return null;
  }

  static String? validatePassword(
    String? value,
    String requiredMessage,
    String invalidMessage,
  ) {
    if (value == null || value.isEmpty) {
      return requiredMessage;
    }

    if (value.length < 8) {
      return invalidMessage;
    }

    return null;
  }

  static String? validateConfirmPassword(
    String? value,
    String password,
    String requiredMessage,
    String mismatchMessage,
  ) {
    if (value == null || value.isEmpty) {
      return requiredMessage;
    }

    if (value != password) {
      return mismatchMessage;
    }

    return null;
  }

  static bool validateBooking({
    required DateTime? selectedDate,
    required int? selectedHour,
    required ClothingTypeEnum? clothingType,
    required LanguageEnum? requiredLanguage,
    required bool? hasCoordinator,
  }) {
    if (selectedDate == null ||
        selectedHour == null ||
        clothingType == null ||
        requiredLanguage == null ||
        hasCoordinator == null) {
      return false;
    }

    return true;
  }

  static void checkServiceDetails({
    required BuildContext context,
    required bool termsChecked,
    required String? selectedPaymentMethod,
  }) {
    if (selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.paymentMethodCheckingMessage)),
      );
      return;
    } else if (termsChecked != true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.termsAndConditionsMessage)),
      );
    } else {
      context.pushReplacement(RoutesNames.checkoutSuccessView);
    }
  }
}
