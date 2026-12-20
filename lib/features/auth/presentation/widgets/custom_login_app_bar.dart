import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class CustomLoginAppBar extends StatelessWidget {
  const CustomLoginAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xff212121),
            ),
            child: Icon(Icons.close, color: AppColors.white, size: 20),
          ),
        ),
        Spacer(),
        Text(context.l10n.language, style: context.medium16Secondary),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.language, color: AppColors.secondary),
        ),
      ],
    );
  }
}
