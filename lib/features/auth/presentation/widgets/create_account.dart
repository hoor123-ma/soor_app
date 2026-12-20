import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(context.l10n.noAccount, style: context.medium14White),
        SizedBox(width: 4),
        GestureDetector(
          onTap: () => context.push(RoutesNames.signUpView),
          child: Text(
            context.l10n.createNewAccount,
            style: context.medium14Secondary,
          ),
        ),
      ],
    );
  }
}
