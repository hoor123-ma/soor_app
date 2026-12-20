import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';

class RateSuccessContent extends StatelessWidget {
  const RateSuccessContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(Assets.assetsImagesRateSuccess),
        Gap(10),
        Text(context.l10n.rateSuccessMessage, style: context.bold20White),
      ],
    );
  }
}
