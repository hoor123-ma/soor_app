import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../data/models/tracking_step.dart';

class TrackingStepItem extends StatelessWidget {
  final TrackingStep step;
  final bool isLast;

  const TrackingStepItem({super.key, required this.step, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              step.isCompleted
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color: step.isCompleted ? AppColors.blue : AppColors.darkGrey_900,
              size: 24,
            ),
            if (!isLast)
              Container(width: 2, height: 20, color: AppColors.darkGrey_900),
          ],
        ),
        const Gap(12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(step.title, style: context.regular14White),
          ),
        ),
      ],
    );
  }
}
