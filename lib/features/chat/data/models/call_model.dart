
class CallModel {
  final String callerId;
  final String receiverId;

  const CallModel({
    required this.callerId,
    required this.receiverId,
  });

  factory CallModel.fromJson(Map<String, dynamic> json) {
    return CallModel(
      callerId: json['callerId'] as String,
      receiverId: json['receiverId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'callerId': callerId,
      'receiverId': receiverId,
    };
  }
}
