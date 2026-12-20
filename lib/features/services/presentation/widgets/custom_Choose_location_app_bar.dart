import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../auth/presentation/widgets/custom_phone_verification_app_bar.dart';

class CustomChooseLocationAppBar extends StatelessWidget {
  const CustomChooseLocationAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomArrowBack(),
        Gap(10),
        Expanded(
          child: CustomTextFormField(
            hintText: context.l10n.searchAboutLocation,
            prefixIcon: Icon(
              CupertinoIcons.search,
              size: 20,
              color: AppColors.darkGrey_900,
            ),
            viewBorder: false,
          ),
        ),
      ],
    );
  }
}
