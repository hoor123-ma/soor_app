import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.isSelected,
    required this.title,
  });

  final bool isSelected;
  final String title;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      curve: Curves.linear,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? AppColors.secondary : AppColors.darkGreyBorder,
        ),
        borderRadius: BorderRadius.circular(16),
        color: AppColors.black,
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: context.medium14White),
          const Gap(4),
          SizedBox(
            width: 18,
            child: isSelected
                ? Icon(Icons.check, size: 18, color: AppColors.secondary)
                : null,
          ),
        ],
      ),
    );
  }
}
