import 'package:flutter/material.dart';

import '../enums/clothing_type_enum.dart';
import 'localization_extension.dart';

extension ClothingTypeEnumLocalizationExtension on ClothingTypeEnum {
  String localizedName(BuildContext context) {
    switch (this) {
      case ClothingTypeEnum.formal:
        return context.l10n.formal;

      case ClothingTypeEnum.fullSuit:
        return context.l10n.fullSuit;

      case ClothingTypeEnum.casual:
        return context.l10n.casual;
    }
  }
}
