import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../features/bookings/data/models/booking_model.dart';
import '../extensions/localization_extension.dart';
import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';
import '../utils/time_utils.dart';

class BookingDetailsCard extends StatelessWidget {
  final BookingModel bookingModel;

  const BookingDetailsCard({super.key, required this.bookingModel});

  @override
  Widget build(BuildContext context) {
    final details = bookingModel.bookingDetails;

    return Card(
      color: AppColors.black,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(context.l10n.bookingDetails, style: context.regular16Grey),
                const Spacer(),
                Text(
                  '${bookingModel.totalPrice.toStringAsFixed(0)} ${context.l10n.currency}',
                  style: context.semiBold16Secondary,
                ),
              ],
            ),
            const Gap(10),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.bookingStartDateTime,
                      style: context.regular14Grey,
                    ),
                    const Gap(5),
                    Text(
                      '${TimeUtils.getBookingDay(context, bookingModel.bookingDetails.date)} '
                      '${TimeUtils.formatTime(context, bookingModel.bookingDetails.startTime)} ',
                      style: context.regular14White,
                    ),
                  ],
                ),
                Gap(60.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.guardsCount,
                      style: context.regular14Grey,
                    ),
                    const Gap(5),
                    Text(
                      '${details.guardsNumber} ${context.l10n.individuals}',
                      style: context.regular14White,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
