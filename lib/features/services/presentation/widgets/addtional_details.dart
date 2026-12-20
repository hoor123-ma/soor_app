import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/language_enum.dart';
import '../../../../core/extensions/clothing_type_enum_localization_extension.dart';
import '../../../../core/extensions/langauge_enum_localization_extension.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/enums/clothing_type_enum.dart';
import 'choices_selector.dart';

class AdditionalDetails extends StatelessWidget {
  const AdditionalDetails({
    super.key,
    required this.onClothingTypeChange,
    required this.onLanguageChange,
    required this.onCoordinatorChange,
    required this.currentCoordinatorChoice,
    required this.currentClothingType,
    required this.currentLanguage,
  });

  final ValueChanged<ClothingTypeEnum> onClothingTypeChange;
  final ValueChanged<LanguageEnum> onLanguageChange;
  final ValueChanged<bool> onCoordinatorChange;

  final ClothingTypeEnum? currentClothingType;
  final LanguageEnum? currentLanguage;
  final bool? currentCoordinatorChoice;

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.additionalDetails, style: context.regular16Grey),
            const Gap(12),
            Text(context.l10n.clothingType, style: context.medium14White),
            Gap(8),
            ChoicesSelector<ClothingTypeEnum>(
              choices: ClothingTypeEnum.values,
              currentChoice: currentClothingType,
              onChoiceChange: onClothingTypeChange,
              getTitle: (choice) => choice.localizedName(context),
            ),
            const Gap(12),
            Text(context.l10n.requiredLanguage, style: context.medium14White),
            Gap(8),
            ChoicesSelector<LanguageEnum>(
              choices: LanguageEnum.values,
              currentChoice: currentLanguage,
              onChoiceChange: onLanguageChange,
              getTitle: (choice) => choice.localizedName(context),
            ),
            const Gap(12),
            Text(context.l10n.hasCoordinator, style: context.medium14White),
            Gap(8),
            ChoicesSelector<bool>(
              choices: const [true, false],
              currentChoice: currentCoordinatorChoice,
              onChoiceChange: onCoordinatorChange,
              getTitle: (choice) => choice ? context.l10n.yes : context.l10n.no,
            ),
          ],
        ),
      ),
    );
  }
}
