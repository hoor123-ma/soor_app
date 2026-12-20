import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';

class CheckoutSuccessView extends StatelessWidget {
  const CheckoutSuccessView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Gap(MediaQuery.sizeOf(context).height / 5),
            Image.asset(Assets.assetsImagesCheckout),
            Gap(10),
            Text(context.l10n.bookingSuccessful, style: context.bold24White),
            Gap(5),
            Text(
              context.l10n.bookingConfirmedMessage,
              style: context.medium16Grey,
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: () {},
                    title: context.l10n.trackOrder,
                  ),
                ),
                Gap(10),
                Expanded(
                  child: CustomButton(
                    backgroungColor: AppColors.black,
                    title: context.l10n.toHome,
                    titleColor: AppColors.secondary,
                    borderColor: AppColors.secondary,
                    onPressed: () =>
                        context.pushReplacement(RoutesNames.mainLayoutView),
                  ),
                ),
              ],
            ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}
