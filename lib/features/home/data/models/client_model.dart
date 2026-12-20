class ClientReviewModel {
  final String name;
  final String review;
  final double rating;

  const ClientReviewModel({
    required this.name,
    required this.review,
    required this.rating,
  });

  ClientReviewModel copyWith({String? name, String? review, double? rating}) {
    return ClientReviewModel(
      name: name ?? this.name,
      review: review ?? this.review,
      rating: rating ?? this.rating,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'review': review, 'rating': rating};
  }

  factory ClientReviewModel.fromJson(Map<String, dynamic> json) {
    return ClientReviewModel(
      name: json['name'] as String,
      review: json['review'] as String,
      rating: (json['rating'] as num).toDouble(),
    );
  }
}
