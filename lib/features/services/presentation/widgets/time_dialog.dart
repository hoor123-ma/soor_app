import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import 'custom_container.dart';

class TimeDialog extends StatefulWidget {
  const TimeDialog({super.key});

  @override
  State<TimeDialog> createState() => _TimeDialogState();
}

class _TimeDialogState extends State<TimeDialog> {
  int? selectedHour;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.black,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.darkGreyBorder),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(context.l10n.chooseTime, style: context.semiBold16White),
                const Spacer(),
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.close, color: AppColors.white),
                ),
              ],
            ),
            const Gap(10),

            Wrap(
              spacing: 6,
              runSpacing: 8,
              children: List.generate(12, (index) {
                final hour = index + 1;
                final isSelected = selectedHour == hour;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedHour = hour;
                    });
                  },
                  child: CustomContainer(
                    isSelected: isSelected,
                    title: "$hour ${context.l10n.pm}",
                  ),
                );
              }),
            ),

            const Gap(20),

            CustomButton(
              onPressed: () {
                if (selectedHour != null) {
                  context.pop(selectedHour);
                }
              },
              title: context.l10n.save,
            ),
          ],
        ),
      ),
    );
  }
}
