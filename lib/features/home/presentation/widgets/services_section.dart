import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_gradient_circle.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(context.l10n.services, style: context.bold16White),
            Spacer(),
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  Text(context.l10n.more, style: context.medium14Secondary),
                  Gap(4),
                  Icon(
                    CupertinoIcons.forward,
                    color: AppColors.secondary,
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
        Gap(10),
        Row(
          children: [
            CustomGradientCircle(
              onTap: () {},
              firstColor: AppColors.secondary,
              secondColor: AppColors.brown,
              svgUrl: Assets.assetsImagesUserIcon,
              title: context.l10n.individualBooking,
            ),
            Gap(10),
            CustomGradientCircle(
              onTap: () {},
              firstColor: AppColors.blue,
              secondColor: AppColors.darkBlue,
              svgUrl: Assets.assetsImagesGroupIcon,
              title: context.l10n.occasions,
            ),
          ],
        ),
      ],
    );
  }
}
