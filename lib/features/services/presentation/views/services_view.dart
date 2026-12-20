import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../widgets/service_card.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Text(context.l10n.services, style: context.semiBold14White),
          Gap(18),
          ServiceCard(
            title: context.l10n.individualBooking,
            subTitle: context.l10n.serviceDescription,
            onPressed: () {
              context.push(RoutesNames.chooseLocationView);
            },
            svgIconUrl: Assets.assetsImagesUserIcon,
            firstIconColor: AppColors.secondary,
            secondIconColor: AppColors.brown,
            iconsize: 32.h,
          ),
          Gap(16),
          ServiceCard(
            title: context.l10n.occasions,
            subTitle: context.l10n.serviceDescription,
            onPressed: () {
              context.push(RoutesNames.chooseLocationView);
            },
            svgIconUrl: Assets.assetsImagesGroupIcon,
            firstIconColor: AppColors.blue,
            secondIconColor: AppColors.darkBlue,
            iconsize: 32.h,
          ),
        ],
      ),
    );
  }
}
