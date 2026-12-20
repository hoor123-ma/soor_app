import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/widgets/custom_button.dart';
import '../widgets/custom_Choose_location_app_bar.dart';

class ChooseLocationView extends StatelessWidget {
  const ChooseLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomChooseLocationAppBar(),
              Gap(MediaQuery.sizeOf(context).height / 1.3),
              CustomButton(
                onPressed: () {
                  context.push(RoutesNames.confirmLocationView);
                },
                title: context.l10n.save,
              ),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
