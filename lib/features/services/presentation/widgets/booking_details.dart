import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

class BookingDetails extends StatelessWidget {
  final DateTime? selectedDate;
  final int? selectedHour;
  final VoidCallback onDateTap;
  final VoidCallback onTimeTap;

  const BookingDetails({
    super.key,
    required this.selectedDate,
    required this.selectedHour,
    required this.onDateTap,
    required this.onTimeTap,
  });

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.bookingDetails,
              style: context.regular16Grey,
            ),
            const Gap(10),
            Text(
              context.l10n.bookingStartDateTime,
              style: context.medium14White,
            ),
            const Gap(8),

            GestureDetector(
              onTap: onDateTap,
              child: AbsorbPointer(
                child: CustomTextFormField(
                  hintText: selectedDate == null
                      ? context.l10n.enterBookingDate
                      : DateFormat('yyyy/MM/dd').format(selectedDate!),
                  suffixIcon: Icon(
                    Icons.calendar_month_rounded,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),

            const Gap(10),

            GestureDetector(
              onTap: onTimeTap,
              child: AbsorbPointer(
                child: CustomTextFormField(
                  hintText: selectedHour == null
                      ? context.l10n.chooseTime
                      : selectedHour.toString(),
                  suffixIcon: Icon(
                    Icons.access_time_rounded,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}