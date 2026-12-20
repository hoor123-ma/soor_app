import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

class AdditionalAddressLocationDataForm extends StatelessWidget {
  const AdditionalAddressLocationDataForm({
    super.key,
    required this.regionNameController,
    required this.houseNumberController,
    required this.floorNumberController,
    required this.additionalAddressDetailsController,
  });

  final TextEditingController regionNameController;
  final TextEditingController houseNumberController;
  final TextEditingController floorNumberController;
  final TextEditingController additionalAddressDetailsController;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          CustomTextFormField(
            hintText: context.l10n.regionName,
            controller: regionNameController,
          ),
          const Gap(12),
          CustomTextFormField(
            hintText: context.l10n.houseNumber,
            controller: houseNumberController,
          ),
          const Gap(12),
          CustomTextFormField(
            hintText: context.l10n.floorNumber,
            controller: floorNumberController,
          ),
          const Gap(12),
          CustomTextFormField(
            hintText: context.l10n.additionalAddressDetails,
            controller: additionalAddressDetailsController,
          ),
        ],
      ),
    );
  }
}
