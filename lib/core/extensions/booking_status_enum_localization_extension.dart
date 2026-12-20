import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../enums/booking_status_enum.dart';


extension BookingStatusEnumLocalizationExtension on BookingStatusEnum {
  String localizedName(BuildContext context) {
    switch (this) {
      case BookingStatusEnum.guardAccepted:
        return context.l10n.guardAccepted;

      case BookingStatusEnum.guardArrived:
        return context.l10n.guardArrived;

      case BookingStatusEnum.completed:
        return context.l10n.ended;
    }
  }
}
