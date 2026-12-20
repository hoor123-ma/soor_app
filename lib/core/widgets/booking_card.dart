import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../features/bookings/data/models/booking_model.dart';
import '../enums/booking_status_enum.dart';
import '../extensions/booking_status_enum_localization_extension.dart';
import '../extensions/localization_extension.dart';
import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';
import '../utils/time_utils.dart';
import 'add_review.dart';

class BookingCard extends StatelessWidget {
  final void Function()? onTap;
  final BookingModel bookingModel;

  const BookingCard({super.key, required this.bookingModel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: AppColors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('#${bookingModel.id}', style: context.bold14White),
                  if (bookingModel.status != null)
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: getColor(bookingModel.status!),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        bookingModel.status!.localizedName(context),
                        style: context.medium14White,
                      ),
                    ),
                ],
              ),
              Gap(12),
              Row(
                children: [
                  Text(
                    ' ${bookingModel.totalPrice.toStringAsFixed(0)} ${context.l10n.currency}',
                    style: context.bold16Secondary,
                  ),
                  Spacer(),
                  Text(
                    '${TimeUtils.getBookingDay(context, bookingModel.bookingDetails.date)} '
                    '${TimeUtils.formatTime(context, bookingModel.bookingDetails.startTime)} '
                    '${context.l10n.to} '
                    '${TimeUtils.formatTime(context, bookingModel.bookingDetails.endTime)}',
                    style: context.regular14Grey,
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
              Gap(10),
              if (bookingModel.status == BookingStatusEnum.completed)
                AddReview(),
            ],
          ),
        ),
      ),
    );
  }

  Color getColor(BookingStatusEnum status) {
    switch (status) {
      case BookingStatusEnum.completed:
        return AppColors.green;
      case BookingStatusEnum.guardAccepted:
        return AppColors.darkBlue;
      default:
        return AppColors.orange;
    }
  }
}
