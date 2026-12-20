import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/theme/colors/app_colors.dart';

class CurrentUserCard extends StatelessWidget {
  final UserModel userModel;
  const CurrentUserCard({super.key, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.darkBlue,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.blue.withValues(alpha: .5),
                shape: BoxShape.circle,
              ),
              child: userModel.image != null
                  ? Image.network(userModel.image!)
                  : Icon(Icons.person_outlined, color: AppColors.babyBlue),
            ),
            Gap(10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(userModel.fullName, style: context.bold14White),
                Gap(5),
                Text(
                  userModel.phone,
                  style: context.regular14Grey,
                  textDirection: TextDirection.ltr,
                ),
              ],
            ),
            Spacer(),
            GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(Assets.assetsImagesEditIcon),
            ),
          ],
        ),
      ),
    );
  }
}
