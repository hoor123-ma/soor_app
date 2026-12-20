import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class AdditionalNotes extends StatelessWidget {
  final TextEditingController _controller;
  const AdditionalNotes({super.key, required TextEditingController controller})
    : _controller = controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLines: 5,
      style: TextStyle(color: AppColors.white),
      decoration: InputDecoration(
        fillColor: AppColors.black,
        filled: true,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.darkGreyBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.darkGreyBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        hintText: context.l10n.additionalNotes,
      ),
    );
  }
}
