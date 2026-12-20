import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_gradient_circle.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final void Function() onPressed;
  final String svgIconUrl;
  final Color firstIconColor;
  final Color secondIconColor;
  final double iconsize;
  const ServiceCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.onPressed,
    required this.svgIconUrl,
    required this.firstIconColor,
    required this.secondIconColor,
    required this.iconsize,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CustomGradientCircle(
              iconSize: iconsize,
              firstColor: firstIconColor,
              secondColor: secondIconColor,
              svgUrl: svgIconUrl,
            ),
            Gap(8),
            Text(title, style: context.medium16White),
            Gap(8),
            Text(subTitle, style: context.regular14Grey),
            Gap(8),
            CustomButton(
              onPressed: onPressed,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(context.l10n.startNow),
                  Icon(CupertinoIcons.forward),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
