import 'package:flutter/material.dart';

import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class RatingItem extends StatelessWidget {
  final String title;
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const RatingItem({
    super.key,
    required this.title,
    required this.rating,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkGrey_300,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        children: [
          Text(title, style: context.medium14White),
          Spacer(),
          ...List.generate(5, (index) {
            return GestureDetector(
              onTap: () {
                onRatingChanged(index + 1);
              },
              child: Icon(
                Icons.star,
                color: index < rating
                    ? AppColors.yellow
                    : AppColors.darkGrey_900,
              ),
            );
          }),
        ],
      ),
    );
  }
}
