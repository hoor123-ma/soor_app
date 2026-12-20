import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class CustomTermsCheckbox extends StatelessWidget {
  final FormFieldValidator<bool>? validator;

  const CustomTermsCheckbox({super.key, this.validator});

  @override
  Widget build(BuildContext context) {
    return FormField<bool>(
      initialValue: false,
      validator: validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  activeColor: Colors.blue,
                  value: field.value ?? false,
                  onChanged: (value) {
                    field.didChange(value);
                  },
                ),
                Expanded(
                  child: Wrap(
                    spacing: 4,
                    children: [
                      Text(
                        context.l10n.termsAndPrivacy,
                        style: context.medium14White,
                      ),
                      Text(
                        context.l10n.privacyPolicy,
                        style: context.medium14Secondary.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 8),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
