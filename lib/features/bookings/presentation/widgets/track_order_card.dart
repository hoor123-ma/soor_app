import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../data/models/booking_model.dart';
import '../../../../core/enums/booking_status_enum.dart';
import '../../data/models/tracking_step.dart';
import 'tracking_step_item.dart';

class TrackOrderCard extends StatelessWidget {
  final BookingModel bookingModel;
  const TrackOrderCard({super.key, required this.bookingModel});

  @override
  Widget build(BuildContext context) {
    final int currentStep = getCurrentStepIndex(bookingModel.status!);
    List<TrackingStep> steps = [
      TrackingStep(
        title: context.l10n.guardAccepted,
        isCompleted: currentStep >= 1,
      ),
      TrackingStep(
        title: context.l10n.guardArrived,
        isCompleted: currentStep >= 2,
      ),
      TrackingStep(title: context.l10n.ended, isCompleted: currentStep >= 3),
    ];
    return Card(
      color: AppColors.black,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.trackOrder, style: context.bold16White),
            const Gap(16),
            ...List.generate(
              steps.length,
              (index) => TrackingStepItem(
                step: steps[index],
                isLast: index == steps.length - 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  int getCurrentStepIndex(BookingStatusEnum status) {
    if (status == BookingStatusEnum.guardAccepted) {
      return 1;
    } else if (status == BookingStatusEnum.guardArrived) {
      return 2;
    } else {
      return 3;
    }
  }
}
