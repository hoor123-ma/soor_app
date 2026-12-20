class AdditionalTimeModel {
  final int durationHours;
  final double price;

  const AdditionalTimeModel({required this.durationHours, required this.price});

  factory AdditionalTimeModel.fromJson(Map<String, dynamic> json) {
    return AdditionalTimeModel(
      durationHours: json['durationMinutes'] as int,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'durationMinutes': durationHours, 'price': price};
  }

  AdditionalTimeModel copyWith({int? durationMinutes, double? price}) {
    return AdditionalTimeModel(
      durationHours: durationMinutes ?? durationHours,
      price: price ?? this.price,
    );
  }
}
