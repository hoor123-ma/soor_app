import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class TermsAndConditionsCard extends StatelessWidget {
  const TermsAndConditionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppColors.black,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          context.l10n.termsAndConditionsContent,
          style: context.regular16White,
        ),
      ),
    );
  }
}
