import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/language_enum.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/widgets/booking_card.dart';
import '../../../bookings/data/models/booking_details_model.dart';
import '../../../bookings/data/models/booking_model.dart';
import '../../../../core/enums/booking_status_enum.dart';
import '../../../../core/enums/clothing_type_enum.dart';
import '../../../../core/enums/payment_method_enum.dart';
import '../../../bookings/data/models/payment_summary_model.dart';

class CurrentBookingSection extends StatelessWidget {
  const CurrentBookingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.currentBooking, style: context.bold16White),
        Gap(8),
        BookingCard(
          bookingModel: BookingModel(
            id: '123456',
            totalPrice: 1150,
            bookingDetails: BookingDetailsModel(
              startTime: '20:00',
              date: DateTime.now(),
              guardsNumber: 1,
              duration: 3,
              clothingType: ClothingTypeEnum.casual,
              requiredLanguage: LanguageEnum.english,
              hasCoordinator: true,
            ),
            paymentSummary: PaymentSummaryModel(
              orderValue: 1000,
              fees: 150,
              total: 1150,
              paymentMethod: PaymentMethodEnum.visa,
            ),
            status: BookingStatusEnum.completed,
          ),
        ),
      ],
    );
  }
}
