import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/booking_status_enum.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../data/models/additional_time_model.dart';
import '../../data/models/booking_model.dart';
import 'extend_time_dialog.dart';
import 'rating_dialog.dart';

class ButtonsSection extends StatelessWidget {
  final BookingModel bookingModel;
  final ValueChanged<BookingModel> onBookingUpdated;

  const ButtonsSection({
    super.key,
    required this.bookingModel,
    required this.onBookingUpdated,
  });

  @override
  Widget build(BuildContext context) {
    final canRate = bookingModel.status == BookingStatusEnum.completed;
    final canExtend = bookingModel.status != BookingStatusEnum.completed;

    return Row(
      children: [
        if (canExtend)
          Expanded(
            child: CustomButton(
              onPressed: () async {
                final newDuration = await showDialog<int>(
                  context: context,
                  builder: (context) {
                    return ExtendTimeDialog(bookingModel: bookingModel);
                  },
                );
                if (newDuration == null) return;

                final updatedBooking = bookingModel.copyWith(
                  additionalTime: AdditionalTimeModel(
                    durationHours: newDuration,
                    price: 50,
                  ),
                );
                onBookingUpdated(updatedBooking);
              },
              title: context.l10n.extendTime,
              backgroungColor: canExtend ? AppColors.white : AppColors.white,
              titleColor: canExtend ? AppColors.secondary : AppColors.secondary,
            ),
          ),

        if (canExtend) const Gap(10),

        Expanded(
          child: CustomButton(
            onPressed: canRate
                ? () async {
                    final rating = await showDialog<double>(
                      context: context,
                      builder: (context) => const RatingDialog(),
                    );

                    if (rating == null) return;

                    debugPrint('Average Rating: $rating');

                    // Send rating to backend
                  }
                : null,
            title: context.l10n.rate,
            disabledBackgroundColor: AppColors.secondary.withValues(alpha: .2),
            disabledForegroundColor: AppColors.white.withValues(alpha: .1),
            backgroungColor: AppColors.secondary,
            titleColor: AppColors.white,
          ),
        ),
      ],
    );
  }
}
