import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class PaymentMethodCard extends StatelessWidget {
  final bool isSelected;
  final void Function(bool?) onChanged;
  final String iconSvgUrl;
  const PaymentMethodCard({
    super.key,
    required this.isSelected,
    required this.onChanged,
    required this.iconSvgUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.darkGrey_100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(8),
        side: BorderSide(
          color: isSelected ? AppColors.secondary : AppColors.darkGreyBorder,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Checkbox(
              value: isSelected,
              onChanged: onChanged,
              activeColor: AppColors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            Text(context.l10n.visa, style: context.semiBold14White),
            Spacer(),
            SvgPicture.asset(iconSvgUrl),
          ],
        ),
      ),
    );
  }
}
