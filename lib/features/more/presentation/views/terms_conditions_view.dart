import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../widgets/terms_conditions_card.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(title: context.l10n.termsAndConditions),
              const Gap(10),
              TermsAndConditionsCard(),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
