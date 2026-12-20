import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/utils/time_utils.dart';
import '../../data/models/message_model.dart';
import 'custom_read_icon.dart';

class CustomMessageContainer extends StatelessWidget {
  final MessageModel message;
  final String currentUserId;

  const CustomMessageContainer({
    super.key,
    required this.message,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    final isMe = message.senderId == currentUserId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.75,
          ),
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isMe ? AppColors.blue : AppColors.darkGrey_100,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(16),
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
          ),
          child: Row(
            children: [
              if (isMe) SvgPicture.asset(Assets.assetsImagesRecieverIcon),

              if (!isMe)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: .8),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.person_outlined, color: AppColors.white),
                ),

              const Gap(8),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isMe ? 'soor' : "Hoor",
                      style: context.semiBold14Grey.copyWith(
                        color: isMe ? AppColors.babyBlue : null,
                      ),
                    ),
                    const Gap(4),
                    Text(message.message, style: context.medium14White),
                  ],
                ),
              ),
            ],
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              TimeUtils.formatDateTime(context, message.createdAt),
              style: context.medium12Grey,
            ),
            CustomReadIcon(isRead: message.isRead),
          ],
        ),

        const Gap(10),
      ],
    );
  }
}
