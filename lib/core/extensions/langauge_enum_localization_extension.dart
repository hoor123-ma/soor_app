import 'package:flutter/material.dart';

import '../enums/language_enum.dart';
import 'localization_extension.dart';

extension LangaugeEnumLocalizationExtension on LanguageEnum {
  String localizedName(BuildContext context) {
    switch (this) {
      case LanguageEnum.arabic:
        return context.l10n.arabic;

      case LanguageEnum.english:
        return context.l10n.english;

    }
  }
}
