import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../services/presentation/widgets/custom_counter.dart';
import '../../data/models/booking_model.dart';

class ExtendTimeDialog extends StatefulWidget {
  final BookingModel bookingModel;

  const ExtendTimeDialog({super.key, required this.bookingModel});

  @override
  State<ExtendTimeDialog> createState() => _ExtendTimeDialogState();
}

class _ExtendTimeDialogState extends State<ExtendTimeDialog> {
  late int duration = 1;

  void increment() {
    setState(() {
      duration++;
    });
  }

  void decrement() {
    if (duration > 1) {
      setState(() {
        duration--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Row(
        children: [
          Text(context.l10n.extendTime, style: context.bold16White),
          Spacer(),
          IconButton(
            onPressed: () => context.pop(),
            icon: Icon(Icons.close),
            color: AppColors.white,
          ),
        ],
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(context.l10n.serviceDurationHours, style: context.medium14White),
            ],
          ),
          Gap(5),
          CustomCounter(
            counter: duration,
            onIncrement: increment,
            onDecrement: decrement,
          ),
          const Gap(20),
          CustomButton(
            onPressed: () => Navigator.pop(context, duration),
            title: context.l10n.confirm,
            backgroungColor: AppColors.secondary,
            titleColor: AppColors.white,
          ),
        ],
      ),
    );
  }
}
