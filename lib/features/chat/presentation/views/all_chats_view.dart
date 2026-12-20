import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../data/models/message_model.dart';
import '../widgets/chatting_card.dart';

class AllChatsView extends StatelessWidget {
  const AllChatsView({super.key});

  static final List<MessageModel> messagesList = [
    MessageModel(
      id: "123456",
      senderId: "12345",
      message: "كيف حالك",
      createdAt: DateTime(2026, 12, 14, 10, 30),
      isRead: true,
      receiverId: '12345',
    ),
    MessageModel(
      id: "123457",
      senderId: "12346",
      message: "تم تأكيد حجزك بنجاح",
      createdAt: DateTime(2026, 12, 14, 9, 15),
      isRead: false,
      receiverId: '12345',
    ),
    MessageModel(
      id: "123458",
      senderId: "12347",
      message: "شكرًا لاستخدامك تطبيق Soor",
      createdAt: DateTime(2026, 12, 13, 18, 45),
      isRead: true,
      receiverId: '12345',
    ),
    MessageModel(
      id: "123459",
      senderId: "12348",
      message: "هل تحتاج إلى أي مساعدة؟",
      createdAt: DateTime(2026, 12, 13, 15, 20),
      isRead: false,
      receiverId: '1234',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              CustomAppBar(title: context.l10n.conversations),
              Gap(20),
              Expanded(
                child: ListView.builder(
                  itemCount: messagesList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ChattingCard(chattingModel: messagesList[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
