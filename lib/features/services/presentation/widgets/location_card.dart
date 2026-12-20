import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.darkGreyBorder,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "الرياض , المملكة العربية السعودية",
                  style: context.medium14White,
                ),
                Spacer(),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(Icons.edit, color: AppColors.white, size: 20),
                    ),
                    Gap(5),
                    Text(context.l10n.edit, style: context.medium14White),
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
