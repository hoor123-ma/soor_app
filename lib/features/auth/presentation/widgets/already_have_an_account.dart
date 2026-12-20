import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';

class AlreadyHaveAnAcccount extends StatelessWidget {
  const AlreadyHaveAnAcccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(context.l10n.alreadyHaveAccount, style: context.medium14White),
        SizedBox(width: 4),
        GestureDetector(
          onTap: () => context.push(RoutesNames.loginView),
          child: Text(context.l10n.login, style: context.medium14Secondary),
        ),
      ],
    );
  }
}
