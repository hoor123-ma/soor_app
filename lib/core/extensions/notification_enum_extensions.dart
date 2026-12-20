import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../enums/notification_type_enum.dart';

extension NotificationTypeLocalization on NotificationTypeEnum {
  String title(BuildContext context) {
    switch (this) {
      case NotificationTypeEnum.bookingAccepted:
        return context.l10n.bookingAcceptedTitle;

      case NotificationTypeEnum.bookingRejected:
        return context.l10n.bookingRejectedTitle;

      case NotificationTypeEnum.paymentSuccess:
        return context.l10n.paymentSuccessTitle;

      case NotificationTypeEnum.bookingReminder:
        return context.l10n.bookingReminderTitle;

      case NotificationTypeEnum.bookingCancelled:
        return context.l10n.bookingCancelledTitle;
    }
  }

  String subTitle(BuildContext context) {
    switch (this) {
      case NotificationTypeEnum.bookingAccepted:
        return context.l10n.bookingAcceptedSubtitle;

      case NotificationTypeEnum.bookingRejected:
        return context.l10n.bookingRejectedSubtitle;

      case NotificationTypeEnum.paymentSuccess:
        return context.l10n.paymentSuccessSubtitle;

      case NotificationTypeEnum.bookingReminder:
        return context.l10n.bookingReminderSubtitle;

      case NotificationTypeEnum.bookingCancelled:
        return context.l10n.bookingCancelledSubtitle;
    }
  }
}
