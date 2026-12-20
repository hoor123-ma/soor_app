import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';

class CustomGradientCircle extends StatelessWidget {
  final Color firstColor;
  final Color secondColor;
  final IconData? icon;
  final String? svgUrl;
  final double? iconSize;
  final Color? iconColor;
  final String? title;
  final Color? titleColor;
  final TextStyle? titleStyle;
  final void Function()? onTap;
  const CustomGradientCircle({
    super.key,
    required this.firstColor,
    required this.secondColor,
    this.icon,
     this.title,
    this.iconSize,
    this.titleColor,
    this.iconColor,
    this.titleStyle,
    this.svgUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: [firstColor, secondColor]),
        ),
        child: Column(
          children: [
            if (icon != null) Icon(icon, color: iconColor ?? AppColors.white),
            if (svgUrl != null)
              SvgPicture.asset(svgUrl!, width: iconSize??20.h, height:iconSize?? 20.h),
            Gap(5),
            if (title != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 5),
                child: Text(title!, style: titleStyle ?? context.medium12White),
              ),
          ],
        ),
      ),
    );
  }
}
