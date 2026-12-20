import 'package:flutter/material.dart';

import '../../../../core/theme/colors/app_colors.dart';

class CustomReadIcon extends StatelessWidget {
  const CustomReadIcon({super.key, required this.isRead});

  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Icon(
      isRead ? Icons.done_all : Icons.done,
      size: 18,
      color: AppColors.secondary,
    );
  }
}
