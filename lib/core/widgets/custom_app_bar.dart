import 'package:flutter/material.dart';

import '../../features/auth/presentation/widgets/custom_phone_verification_app_bar.dart';
import '../extensions/text_style_extension.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomArrowBack(),
        Expanded(
          child: Center(child: Text(title, style: context.semiBold16White)),
        ),
      ],
    );
  }
}
