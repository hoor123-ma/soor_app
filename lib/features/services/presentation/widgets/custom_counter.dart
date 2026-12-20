import 'package:flutter/material.dart';

import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class CustomCounter extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CustomCounter({
    super.key,
    required this.counter,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onIncrement,
            icon: Icon(Icons.add, color: AppColors.white),
          ),
          const Spacer(),
          Text(counter.toString(), style: context.medium14White),
          const Spacer(),
          IconButton(
            onPressed: onDecrement,
            icon: Icon(Icons.remove_outlined, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}
