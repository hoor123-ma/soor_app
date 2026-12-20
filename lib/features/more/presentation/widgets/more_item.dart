import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';

class MoreItem extends StatelessWidget {
  final String svgIconUrl;
  final String title;
  final String? value;
  final void Function() onPressed;
  const MoreItem({
    super.key,
    required this.svgIconUrl,
    required this.title,
    this.value,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: SizedBox(
          height: 40,
          child: Row(
            children: [
              SvgPicture.asset(svgIconUrl),
              Gap(10),
              Text(title, style: context.medium14White),
              Spacer(),
              if (value != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 16),
                  child: Text(value!, style: context.medium14Secondary),
                ),
              if (value == null)
                IconButton(
                  onPressed: onPressed,
                  icon: Icon(
                    CupertinoIcons.forward,
                    color: AppColors.darkGrey_900,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
