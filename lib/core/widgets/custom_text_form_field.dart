// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../theme/colors/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  final bool isPhone;
  final String hintText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool viewBorder;
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.validator,
    this.controller,
    this.isPhone = false,
    this.prefixIcon,
    this.viewBorder = true, this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
      textDirection: isPhone ? TextDirection.ltr : Directionality.of(context),
      textAlign: (isPhone && Directionality.of(context) == TextDirection.rtl)
          ? TextAlign.right
          : TextAlign.start,
      style: TextStyle(color: AppColors.white),
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
        hintText: hintText,
        hintTextDirection: isPhone ? TextDirection.ltr : null,
        hintStyle: TextStyle(color: AppColors.darkGrey_900),
        fillColor: AppColors.darkGrey_100,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: viewBorder == true
              ? BorderSide(color: AppColors.darkGreyBorder)
              : BorderSide.none,
        ),
      ),
    );
  }
}
