import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/enums/payment_method_enum.dart';

class PaymentMethodCard extends StatelessWidget {
  final PaymentMethodEnum paymnetMethod;
  const PaymentMethodCard({super.key, required this.paymnetMethod});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Text(context.l10n.paymentMethods, style: context.semiBold16White),
            Spacer(),

            SvgPicture.asset(getIconUrl(paymnetMethod)),
          ],
        ),
      ),
    );
  }

  String getIconUrl(PaymentMethodEnum paymentMethod) {
    switch (paymentMethod) {
      case PaymentMethodEnum.visa:
        return Assets.assetsImagesVisaLogo;
      case PaymentMethodEnum.mada:
        return Assets.assetsImagesMada;
      default:
        return Assets.assetsImagesApplePay;
    }
  }
}
