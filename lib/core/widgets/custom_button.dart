import 'package:flutter/material.dart';

import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';

class CustomButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget? child;
  final String? title;
  final Color? backgroungColor;
  final Color? titleColor;
  final double? width;
  final Color? borderColor;
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;
  const CustomButton({
    super.key,
    required this.onPressed,
    this.child,
    this.title,
    this.backgroungColor,
    this.titleColor,
    this.width,
    this.borderColor, this.disabledBackgroundColor, this.disabledForegroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor: disabledBackgroundColor,
          disabledForegroundColor:disabledForegroundColor ,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: borderColor ?? Colors.transparent),
            borderRadius: BorderRadiusGeometry.circular(8),
          ),
          backgroundColor: backgroungColor ?? AppColors.secondary,
          foregroundColor: titleColor ?? AppColors.white,
        ),
        child:
            child ??
            Text(
              title ?? "",
              style: titleColor == null
                  ? context.medium14White
                  : context.medium14White.copyWith(color: titleColor),
            ),
      ),
    );
  }
}
