import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/colors/app_colors.dart';

class CustomCloseIcon extends StatelessWidget {
  const CustomCloseIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pop(),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.darkGrey_100,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.close, color: AppColors.white, size: 20),
        ),
      ),
    );
  }
}
