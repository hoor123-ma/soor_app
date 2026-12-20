import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../data/models/booking_model.dart';

class ExtendTimeCard extends StatelessWidget {
  final BookingModel bookingModel;
  const ExtendTimeCard({super.key, required this.bookingModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Text(context.l10n.extendTime, style: context.semiBold16White),
            Spacer(),
            Text(
              "${bookingModel.additionalTime!.durationHours} ${context.l10n.hours}",
              style: context.semiBold16White,
            ),
          ],
        ),
      ),
    );
  }
}
