import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import 'custom_counter.dart';

class NumberAndTimeDetails extends StatelessWidget {
  final int guardsCount;
  final int durationHours;

  final ValueChanged<int> onGuardsChanged;
  final ValueChanged<int> onDurationChanged;

  const NumberAndTimeDetails({
    super.key,
    required this.guardsCount,
    required this.durationHours,
    required this.onGuardsChanged,
    required this.onDurationChanged,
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
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.numberAndDuration, style: context.regular16Grey),
            const Gap(10),
            Text(
              context.l10n.requiredGuardsCount,
              style: context.medium14White,
            ),
            CustomCounter(
              counter: guardsCount,
              onIncrement: () {
                onGuardsChanged(guardsCount + 1);
              },
              onDecrement: () {
                if (guardsCount > 0) {
                  onGuardsChanged (guardsCount - 1);
                }
              },
            ),

            const Gap(10),

            Row(
              children: [
                Text(
                  context.l10n.serviceDurationHours,
                  style: context.medium14White,
                ),
                const Gap(4),
                Text(
                  context.l10n.minimumThreeHours,
                  style: context.regular14Grey,
                ),
              ],
            ),

            const Gap(4),

            CustomCounter(
              counter: durationHours,
              onIncrement: () {
                onDurationChanged(durationHours + 1);
              },
              onDecrement: () {
                if (durationHours > 3) {
                  onDurationChanged(durationHours - 1);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
