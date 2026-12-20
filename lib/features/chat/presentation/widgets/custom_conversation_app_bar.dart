import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/widgets/custom_logo.dart';
import '../../../auth/presentation/widgets/custom_phone_verification_app_bar.dart';
import '../../data/models/call_model.dart';

class CustomConversationAppBar extends StatelessWidget {
  final String currentUserId;
  final String otherUserId;

  const CustomConversationAppBar({
    super.key,
    required this.currentUserId,
    required this.otherUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomArrowBack(),
        const Spacer(),
        CustomLogo(),
        const Spacer(),
        GestureDetector(
          onTap: () {
            context.push(
              RoutesNames.callView,
              extra: CallModel(
                callerId: currentUserId,
                receiverId: otherUserId,
              ),
            );
          },
          child: SvgPicture.asset(Assets.assetsImagesCallIcon),
        ),
      ],
    );
  }
}
