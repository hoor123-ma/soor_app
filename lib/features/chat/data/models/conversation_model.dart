
class ConversationModel {
  final String id;
  final String firstUserId;
  final String secondUserId;

  const ConversationModel({
    required this.id,
    required this.firstUserId,
    required this.secondUserId,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json['id'] as String,
      firstUserId: json['firstUserId'] as String,
      secondUserId: json['secondUserId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstUserId': firstUserId,
      'secondUserId': secondUserId,
    };
  }

  ConversationModel copyWith({
    String? id,
    String? firstUserId,
    String? secondUserId,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      firstUserId: firstUserId ?? this.firstUserId,
      secondUserId: secondUserId ?? this.secondUserId,
    );
  }
}
