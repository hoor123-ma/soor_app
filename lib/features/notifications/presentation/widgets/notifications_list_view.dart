import 'package:flutter/material.dart';

import '../../data/models/notification_model.dart';
import 'notification_card.dart';

class NoticationsListView extends StatelessWidget {
  const NoticationsListView({super.key, required this.notifications});

  final List<NotificationModel> notifications;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 6),
          child: NotificationCard(notificationModel: notifications[index]),
        );
      },
    );
  }
}
