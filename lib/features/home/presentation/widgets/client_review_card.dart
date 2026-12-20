import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../data/models/client_model.dart';
import 'client_review_rating.dart';

class ClientReviewCard extends StatelessWidget {
  final ClientReviewModel clientReviewModel;

  const ClientReviewCard({super.key, required this.clientReviewModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(clientReviewModel.name, style: context.bold14White),
                ClientReviewRating(clientReviewModel: clientReviewModel),
              ],
            ),
            SizedBox(height: 12.h),
            Text(clientReviewModel.review, style: context.regular14Grey),
          ],
        ),
      ),
    );
  }
}
