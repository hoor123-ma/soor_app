import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../data/models/client_model.dart';

class ClientReviewRating extends StatelessWidget {
  const ClientReviewRating({super.key, required this.clientReviewModel});

  final ClientReviewModel clientReviewModel;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        children: [
          ...List.generate(5, (index) {
            final rating = clientReviewModel.rating;

            IconData icon;

            if (rating >= index + 1) {
              icon = Icons.star;
            } else if (rating >= index + 0.5) {
              icon = Icons.star_half;
            } else {
              icon = Icons.star_border;
            }

            return Icon(icon, color: AppColors.yellow, size: 20.sp);
          }),
        ],
      ),
    );
  }
}
