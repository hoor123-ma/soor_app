import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/language_enum.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/widgets/booking_card.dart';
import '../../data/models/booking_details_model.dart';
import '../../data/models/booking_model.dart';
import '../../../../core/enums/booking_status_enum.dart';
import '../../../../core/enums/clothing_type_enum.dart';
import '../../../../core/enums/payment_method_enum.dart';
import '../../data/models/payment_summary_model.dart';

class BookingsView extends StatelessWidget {
  const BookingsView({super.key});

  static final List<BookingModel> bookings = [
    BookingModel(
      id: '#123458',
      totalPrice: 1600,
      bookingDetails: BookingDetailsModel(
        startTime: '14:00',
        date: DateTime.now().add(const Duration(days: 1)),
        guardsNumber: 2,
        duration: 5,
        clothingType: ClothingTypeEnum.casual,
        requiredLanguage: LanguageEnum.arabic,
        hasCoordinator: false,
      ),
      paymentSummary: PaymentSummaryModel(
        orderValue: 1500,
        fees: 100,
        total: 1600,
        paymentMethod: PaymentMethodEnum.applePay,
      ),

      status: BookingStatusEnum.guardAccepted,
    ),

    BookingModel(
      id: '#123457',
      totalPrice: 850,
      bookingDetails: BookingDetailsModel(
        startTime: '09:00',
        date: DateTime.now().subtract(const Duration(days: 1)),
        guardsNumber: 2,
        duration: 3,
        clothingType: ClothingTypeEnum.casual,
        requiredLanguage: LanguageEnum.arabic,
        hasCoordinator: false,
      ),
      paymentSummary: PaymentSummaryModel(
        orderValue: 750,
        fees: 100,
        total: 850,
        paymentMethod: PaymentMethodEnum.mada,
      ),

      status: BookingStatusEnum.guardArrived,
    ),

    BookingModel(
      id: '#123456',
      totalPrice: 1150,
      bookingDetails: BookingDetailsModel(
        startTime: '20:00',
        date: DateTime.now(),
        guardsNumber: 1,
        duration: 3,
        clothingType: ClothingTypeEnum.formal,
        requiredLanguage: LanguageEnum.english,
        hasCoordinator: false,
      ),
      paymentSummary: PaymentSummaryModel(
        orderValue: 1000,
        fees: 150,
        total: 1150,
        paymentMethod: PaymentMethodEnum.visa,
      ),
      status: BookingStatusEnum.completed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Text(context.l10n.bookings, style: context.semiBold16White),
          const Gap(20),
          Expanded(
            child: ListView.builder(
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                return BookingCard(
                  bookingModel: bookings[index],
                  onTap: () => context.push(
                    RoutesNames.bookingDetailsView,
                    extra: bookings[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
