import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/language_enum.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../bookings/data/models/booking_details_model.dart';
import '../../../bookings/data/models/booking_model.dart';
import '../../../../core/enums/clothing_type_enum.dart';
import '../../../bookings/data/models/payment_summary_model.dart';
import '../widgets/additional_notes.dart';
import '../widgets/addtional_details.dart';
import '../widgets/booking_details.dart';
import '../widgets/date_dialog.dart';
import '../widgets/number_and_time_details.dart';
import '../widgets/time_dialog.dart';

class AddDetailsView extends StatefulWidget {
  const AddDetailsView({super.key});

  @override
  State<AddDetailsView> createState() => _AddDetailsViewState();
}

class _AddDetailsViewState extends State<AddDetailsView> {
  DateTime? selectedDate;
  int? selectedHour;
  int guardsCount = 1;
  int duration = 3;
  ClothingTypeEnum? clothingType;
  LanguageEnum? requiredLanguage;
  bool? hasCoordinator;

  late final TextEditingController _notesController;
  @override
  void initState() {
    _notesController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(title: context.l10n.details),
              const Gap(10),
              BookingDetails(
                selectedDate: selectedDate,
                selectedHour: selectedHour,
                onDateTap: selectBookingDate,
                onTimeTap: selectTime,
              ),
              const Gap(10),
              NumberAndTimeDetails(
                guardsCount: guardsCount,
                durationHours: duration,
                onGuardsChanged: (value) {
                  setState(() {
                    guardsCount = value;
                  });
                },
                onDurationChanged: (value) {
                  setState(() {
                    duration = value;
                  });
                },
              ),
              const Gap(10),

              AdditionalDetails(
                onClothingTypeChange: (value) {
                  setState(() {
                    clothingType = value;
                  });
                },
                onLanguageChange: (value) {
                  setState(() {
                    requiredLanguage = value;
                  });
                },
                onCoordinatorChange: (value) {
                  setState(() {
                    hasCoordinator = value;
                  });
                },
                currentCoordinatorChoice: hasCoordinator,
                currentClothingType: clothingType,
                currentLanguage: requiredLanguage,
              ),
              const Gap(10),

              AdditionalNotes(controller: _notesController),
              Gap(10),
              CustomButton(
                onPressed: () {
                  if (!AppValidators.validateBooking(
                    selectedDate: selectedDate,
                    selectedHour: selectedHour,
                    clothingType: clothingType,
                    requiredLanguage: requiredLanguage,
                    hasCoordinator: hasCoordinator,
                  )) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          context.l10n.pleaseCompleteAllRequiredFields,
                        ),
                      ),
                    );
                    return;
                  }

                  final booking = BookingModel(
                    id: "#123456",
                    totalPrice: 1150,
                    bookingDetails: BookingDetailsModel(
                      startTime:
                          '${selectedHour!.toString().padLeft(2, '0')}:00',
                      date: selectedDate!,
                      guardsNumber: guardsCount,
                      duration: duration,
                      clothingType: clothingType!,
                      requiredLanguage: requiredLanguage!,
                      hasCoordinator: hasCoordinator!,
                    ),
                    paymentSummary: PaymentSummaryModel(
                      orderValue: 1500,
                      fees: 50,
                      total: 1550,
                    ),
                  );
                  context.push(RoutesNames.reviewDetailsView, extra: booking);
                },
                title: context.l10n.request,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> selectBookingDate() async {
    final result = await showDialog<DateTime>(
      context: context,
      builder: (context) => const DateDialog(),
    );

    if (result != null) {
      setState(() {
        selectedDate = result;
      });
    }
  }

  Future<void> selectTime() async {
    final result = await showDialog<int>(
      context: context,
      builder: (context) => const TimeDialog(),
    );

    if (result != null) {
      setState(() {
        selectedHour = result;
      });
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
}
