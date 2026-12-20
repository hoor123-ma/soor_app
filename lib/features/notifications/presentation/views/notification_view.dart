import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/notification_type_enum.dart';
import '../../data/models/notification_model.dart';
import '../widgets/custom_notification_app_bar.dart';
import '../widgets/notifications_list_view.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  static List<NotificationModel> notifications = [
    NotificationModel(
      type: NotificationTypeEnum.bookingAccepted,
      date: DateTime(2026, 12, 14),
    ),
    NotificationModel(
      type: NotificationTypeEnum.paymentSuccess,
      date: DateTime(2026, 12, 13),
    ),
    NotificationModel(
      type: NotificationTypeEnum.bookingReminder,
      date: DateTime(2026, 12, 12),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            CustomNotificationsAppBar(),
            Gap(10),
            Expanded(child: NoticationsListView(notifications: notifications)),
          ],
        ),
      ),
    );
  }
}
