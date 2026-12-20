import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class TermsAndConditions extends StatelessWidget {
  final bool isChecked;
  final void Function(bool) onChanged;
  const TermsAndConditions({
    super.key,
    required this.isChecked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: isChecked,
           onChanged: (value) => onChanged(value ?? false),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          side: BorderSide(color: AppColors.darkGrey_900, width: 1.5),
          activeColor: AppColors.blue,
        ),
        Text(context.l10n.agreeTo, style: context.medium14White),
        Gap(4),
        Text(
          context.l10n.termsAndConditions,
          style: context.medium14Blue.copyWith(
            decoration: TextDecoration.underline,
            decorationColor: AppColors.blue,
          ),
        ),
      ],
    );
  }
}
