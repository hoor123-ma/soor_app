import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../data/models/conversation_model.dart';
import '../../data/models/message_model.dart';
import 'custom_read_icon.dart';

class ChattingCard extends StatelessWidget {
  final MessageModel chattingModel;

  const ChattingCard({super.key, required this.chattingModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
          RoutesNames.conversationView,
          extra: ConversationModel(
            id: "1234",
            firstUserId: chattingModel.receiverId,
            secondUserId: chattingModel.senderId,
          ),
        );
      },
      child: Card(
        color: AppColors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: AppColors.darkGreyBorder),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SvgPicture.asset(Assets.assetsImagesSoorIcon),
              Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Soor', style: context.semiBold14Secondary),
                    Gap(6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            chattingModel.message,
                            style: context.medium14White,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Gap(8),
                        CustomReadIcon(isRead: chattingModel.isRead),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
