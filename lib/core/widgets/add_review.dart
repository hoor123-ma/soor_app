import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../extensions/localization_extension.dart';
import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';

class AddReview extends StatelessWidget {
  const AddReview({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Row(
        children: [
          Text(context.l10n.addReview, style: context.medium14Blue),
          Gap(8),
          Icon(CupertinoIcons.forward, color: AppColors.blue, size: 18),
        ],
      ),
    );
  }
}
