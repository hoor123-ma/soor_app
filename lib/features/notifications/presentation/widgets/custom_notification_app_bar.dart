import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/widgets/custom_close_icon.dart';

class CustomNotificationsAppBar extends StatelessWidget {
  const CustomNotificationsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCloseIcon(),
        Spacer(),
        Text(context.l10n.notifications, style: context.semiBold16White),
        Spacer(),
      ],
    );
  }
}
