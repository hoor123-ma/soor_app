import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';

class ResendCode extends StatelessWidget {
  const ResendCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(context.l10n.receiveCode, style: context.medium14Grey),
        SizedBox(width: 4),
        Text(context.l10n.resendCode, style: context.medium14Secondary),
      ],
    );
  }
}
