import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import 'payment_method_card.dart';

class PaymentMethodsSelection extends StatelessWidget {
  final String? selectedMethod;
  final List<String> paymentMethods;
  final void Function(String) onChanged;
  final List<String> iconUrls;
  const PaymentMethodsSelection({
    super.key,
    required this.selectedMethod,
    required this.paymentMethods,
    required this.onChanged,
    required this.iconUrls,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 6),
              child: Text(
                context.l10n.paymentMethods,
                style: context.semiBold14White,
              ),
            ),
            Gap(10),
            Column(
              children: List.generate(paymentMethods.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: PaymentMethodCard(
                    isSelected: selectedMethod == paymentMethods[index],
                    onChanged: (value) {
                      onChanged(paymentMethods[index]);
                    },
                    iconSvgUrl: iconUrls[index],
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
