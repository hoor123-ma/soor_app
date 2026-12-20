import 'package:flutter/material.dart';

import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';

class CustomPasswordField extends StatefulWidget {
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final String hintText;
  final TextEditingController? controller;

  const CustomPasswordField({
    super.key,
    this.validator,
    required this.hintText,
    this.controller,
    this.prefixIcon,
  });

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool isPasswordHidden = true;
  late final TextEditingController _passwordController;
  @override
  void initState() {
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(color: AppColors.white),
      controller: widget.controller,
      obscureText: isPasswordHidden,
      validator: widget.validator,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
        suffixIcon: GestureDetector(
          child: Icon(
            color: AppColors.white,
            size: 20,
            isPasswordHidden
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onTap: () {
            setState(() {
              isPasswordHidden = !isPasswordHidden;
            });
          },
        ),

        fillColor: AppColors.darkGrey_100,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.darkGreyBorder),
        ),
        prefixIcon: widget.prefixIcon,
        hintStyle: context.regular16Grey,
        hintText: widget.hintText,
      ),
    );
  }
}
