import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';

class DateDialog extends StatefulWidget {
  const DateDialog({super.key});

  @override
  State<DateDialog> createState() => _DateDialogState();
}

class _DateDialogState extends State<DateDialog> {
  DateTime selectedDate = DateUtils.dateOnly(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.dark(
          primary: AppColors.secondary,
          onPrimary: AppColors.white,
          surface: AppColors.black,
          onSurface: AppColors.white,
        ),
      ),
      child: Dialog(
        backgroundColor: AppColors.black,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.darkGreyBorder),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    context.l10n.chooseDate,
                    style: context.semiBold16White,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(Icons.close, color: AppColors.white),
                  ),
                ],
              ),

              CalendarDatePicker(
                initialDate: selectedDate,
                firstDate: DateUtils.dateOnly(DateTime.now()),
                lastDate: DateTime(2030),
                onDateChanged: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
              ),

              CustomButton(
                title: context.l10n.save,
                onPressed: () {
                  context.pop(selectedDate);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}