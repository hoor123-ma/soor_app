// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/booking_details_card.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/payment_summary.dart';
import '../../../bookings/data/models/booking_model.dart';
import '../widgets/location_card.dart';
import '../widgets/payment_methods_selection.dart';
import '../widgets/terms_and_conditions.dart';

class ReviewDetailsView extends StatefulWidget {
  final BookingModel bookingModel;
  const ReviewDetailsView({super.key, required this.bookingModel});

  @override
  State<ReviewDetailsView> createState() => _ReviewDetailsViewState();
}

class _ReviewDetailsViewState extends State<ReviewDetailsView> {
  String? selectedMethod;
  bool termsChecked = false;
  final List<String> iconUrls = [
    Assets.assetsImagesVisaLogo,
    Assets.assetsImagesApplePay,
    Assets.assetsImagesMada,
  ];
  @override
  Widget build(BuildContext context) {
    List<String> paymentMethods = [
      context.l10n.visa,
      context.l10n.applePay,
      context.l10n.mada,
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          minimum: EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              CustomAppBar(title: context.l10n.reviewDetails),
              Gap(20),
              LocationCard(),
              Gap(10),
              BookingDetailsCard(bookingModel: widget.bookingModel),
              Gap(10),
              PaymentMethodsSelection(
                selectedMethod: selectedMethod,
                paymentMethods: paymentMethods,
                onChanged: (value) {
                  setState(() {
                    selectedMethod = value;
                  });
                },
                iconUrls: iconUrls,
              ),
              Gap(10),
              PaymentSummary(
                paymentSummary: widget.bookingModel.paymentSummary,
              ),
              Gap(10),
              TermsAndConditions(
                isChecked: termsChecked,
                onChanged: (value) {
                  setState(() {
                    termsChecked = value;
                  });
                },
              ),
              CustomButton(
                onPressed: () {
                  AppValidators.checkServiceDetails(
                    context: context,
                    termsChecked: termsChecked,
                    selectedPaymentMethod: selectedMethod,
                  );
                },
                title: context.l10n.payment,
              ),
              Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
