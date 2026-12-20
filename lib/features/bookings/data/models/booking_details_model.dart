import 'package:intl/intl.dart';

import '../../../../core/enums/language_enum.dart';
import '../../../../core/enums/clothing_type_enum.dart';

class BookingDetailsModel {
  final String startTime;
  final String endTime;
  final DateTime date;
  final int guardsNumber;
  final int duration;

  // Service details
  final ClothingTypeEnum clothingType;
  final LanguageEnum requiredLanguage;
  final bool hasCoordinator;
  final String? additionalNotes;

  BookingDetailsModel({
    required this.startTime,
    required this.date,
    required this.guardsNumber,
    required this.duration,
    required this.clothingType,
    required this.requiredLanguage,
    required this.hasCoordinator,
    this.additionalNotes,
  }) : endTime = _calculateEndTime(startTime, duration);

  static String _calculateEndTime(String startTime, int duration) {
  final start = DateFormat('HH:mm').parse(startTime);
  final end = start.add(Duration(hours: duration));

  return DateFormat('hh:mm a', 'en').format(end);
}

  factory BookingDetailsModel.fromJson(Map<String, dynamic> json) {
    return BookingDetailsModel(
      startTime: json['startTime'] as String,
      date: DateTime.parse(json['date'] as String),
      guardsNumber: json['guardsNumber'] as int,
      duration: json['duration'] as int,

      clothingType: ClothingTypeEnum.values.byName(
        json['clothingType'] as String,
      ),

      requiredLanguage: LanguageEnum.values.byName(
        json['requiredLanguage'] as String,
      ),

      hasCoordinator: json['hasCoordinator'] as bool,
      additionalNotes: json['additionalNotes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startTime': startTime,
      'endTime': endTime,
      'date': date.toIso8601String(),
      'guardsNumber': guardsNumber,
      'duration': duration,
      'clothingType': clothingType.name,
      'requiredLanguage': requiredLanguage.name,
      'hasCoordinator': hasCoordinator,
      'additionalNotes': additionalNotes,
    };
  }

  BookingDetailsModel copyWith({
    String? startTime,
    DateTime? date,
    int? guardsNumber,
    int? duration,
    ClothingTypeEnum? clothingType,
    LanguageEnum? requiredLanguage,
    bool? hasCoordinator,
    String? additionalNotes,
  }) {
    return BookingDetailsModel(
      startTime: startTime ?? this.startTime,
      date: date ?? this.date,
      guardsNumber: guardsNumber ?? this.guardsNumber,
      duration: duration ?? this.duration,
      clothingType: clothingType ?? this.clothingType,
      requiredLanguage: requiredLanguage ?? this.requiredLanguage,
      hasCoordinator: hasCoordinator ?? this.hasCoordinator,
      additionalNotes: additionalNotes ?? this.additionalNotes,
    );
  }
}
