import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../features/bookings/data/models/payment_summary_model.dart';
import '../extensions/localization_extension.dart';
import '../extensions/text_style_extension.dart';
import '../theme/colors/app_colors.dart';

class PaymentSummary extends StatelessWidget {
  final PaymentSummaryModel paymentSummary;

  const PaymentSummary({
    super.key,
    required this.paymentSummary,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.darkGreyBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.paymentSummary,
              style: context.semiBold16White,
            ),
            const Gap(10),

            _buildRow(
              context,
              title: context.l10n.orderValue,
              value: paymentSummary.orderValue,
            ),
            const Gap(8),

            _buildRow(
              context,
              title: context.l10n.serviceFee,
              value: paymentSummary.fees,
            ),
            const Gap(8),

            _buildRow(
              context,
              title: context.l10n.totalAmount,
              value: paymentSummary.total,
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(
    BuildContext context, {
    required String title,
    required num value,
    bool isTotal = false,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: isTotal
              ? context.bold14Secondary
              : context.regular14Grey,
        ),
        const Spacer(),
        Text(
          '$value ${context.l10n.currency}',
          style: isTotal
              ? context.bold14Secondary
              : context.regular14Grey,
        ),
      ],
    );
  }
}