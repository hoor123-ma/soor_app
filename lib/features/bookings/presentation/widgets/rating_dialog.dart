import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import 'rate_success_content.dart';
import 'send_rate_content.dart';

class RatingDialog extends StatefulWidget {
  const RatingDialog({super.key});

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  bool israted = false;
  final Map<String, int> ratings = {
    'appearance': 0,
    'punctuality': 0,
    'communicationStyle': 0,
    "securityAndTrust": 0,
    'overall': 0,
  };

  double get averageRating {
    final total = ratings.values.reduce((a, b) => a + b);
    return total / ratings.length;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.black,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      titlePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Row(
        children: [
          Text(context.l10n.rate, style: context.bold16White),
          Spacer(),
          IconButton(
            onPressed: () => context.pop(),
            icon: Icon(Icons.close),
            color: AppColors.white,
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          israted ? RateSuccessContent() : SendRateContent(ratings: ratings),
          Gap(10),
          CustomButton(
            onPressed: () {
              !israted
                  ? setState(() {
                      israted = true;
                    })
                  : context.pop(averageRating);
            },
            title: israted ? context.l10n.close : context.l10n.send,
          ),
        ],
      ),
    );
  }
}
