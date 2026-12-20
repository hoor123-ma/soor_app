import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../data/models/conversation_model.dart';
import '../../data/models/message_model.dart';
import '../widgets/custom_conversation_app_bar.dart';
import '../widgets/custom_message_container.dart';

class ConversationView extends StatelessWidget {
  final ConversationModel conversationModel;

  const ConversationView({super.key, required this.conversationModel});

  // Mock other user name
  static const String otherUserName = 'Mohamed';

  //mock current user Id
  static const String currentUserId = "user_123";

  // Mock messages
  static final List<MessageModel> messages = [
    MessageModel(
      id: '1',
      senderId: 'user_123',
      receiverId: 'user_456',
      message: 'السلام عليكم',
      createdAt: DateTime(2026, 12, 14, 10, 0),
      isRead: true,
    ),
    MessageModel(
      id: '2',
      senderId: 'user_456',
      receiverId: 'user_123',
      message: 'وعليكم السلام، إزيك؟',
      createdAt: DateTime(2026, 12, 14, 10, 2),
      isRead: true,
    ),
    MessageModel(
      id: '3',
      senderId: 'user_123',
      receiverId: 'user_123',
      message: 'الحمد لله، كنت عايز أسألك عن الحجز',
      createdAt: DateTime(2026, 12, 14, 10, 5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final otherUserId = conversationModel.firstUserId == currentUserId
        ? conversationModel.secondUserId
        : conversationModel.firstUserId;

    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            CustomConversationAppBar(
              currentUserId: currentUserId,
              otherUserId: otherUserId,
            ),
            Gap(10),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return CustomMessageContainer(
                    message: messages[index],
                    currentUserId: currentUserId,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
