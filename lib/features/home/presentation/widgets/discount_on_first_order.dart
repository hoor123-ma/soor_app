import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';

class DiscountOnFirstOrder extends StatelessWidget {
  const DiscountOnFirstOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.discout50, style: context.bold24White),
          Gap(2),
          Text(context.l10n.firstOrder, style: context.bold24White),
          Gap(10),
          CustomButton(
            backgroungColor: AppColors.blue,
            width: MediaQuery.sizeOf(context).width / 2.9,
            onPressed: () {},
            child: Row(
              children: [
                Text(context.l10n.bookNow),
                Gap(8),
                Icon(Icons.arrow_forward),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
