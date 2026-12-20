import '../../../../core/enums/notification_type_enum.dart';

class NotificationModel {
  final NotificationTypeEnum type;
  final DateTime date;

  const NotificationModel({required this.type, required this.date});
}
