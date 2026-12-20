import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../widgets/additional_address_location_data_form.dart';
import '../widgets/location_card.dart';

class ConfirmLocationView extends StatefulWidget {
  const ConfirmLocationView({super.key});

  @override
  State<ConfirmLocationView> createState() => _ConfirmLocationViewState();
}

class _ConfirmLocationViewState extends State<ConfirmLocationView> {
  final regionNameController = TextEditingController();
  final houseNumberController = TextEditingController();
  final floorNumberController = TextEditingController();
  final additionalAddressDetailsController = TextEditingController();

  @override
  void dispose() {
    regionNameController.dispose();
    houseNumberController.dispose();
    floorNumberController.dispose();
    additionalAddressDetailsController.dispose();
    super.dispose();
  }

  void confirmLocation() {
    final regionName = regionNameController.text;
    final houseNumber = houseNumberController.text;
    final floorNumber = floorNumberController.text;
    final additionalDetails = additionalAddressDetailsController.text;
    context.push(RoutesNames.addDetailsView);
    // Handle confirmation
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(title: context.l10n.confirmLocation),
              Gap(20),
              LocationCard(),
              Gap(20),
              Text(
                context.l10n.additionalLocationData,
                style: context.semiBold16White,
              ),
              const Gap(14),
              AdditionalAddressLocationDataForm(
                regionNameController: regionNameController,
                houseNumberController: houseNumberController,
                floorNumberController: floorNumberController,
                additionalAddressDetailsController:
                    additionalAddressDetailsController,
              ),
              const Gap(20),
              CustomButton(
                title: context.l10n.confirm,
                onPressed: confirmLocation,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
