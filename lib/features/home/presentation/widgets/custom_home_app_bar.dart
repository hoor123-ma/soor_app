import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/widgets/custom_logo.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomLogo(),
        Spacer(),
        IconButton(
          onPressed: () {
            context.push(RoutesNames.notificationsView);
          },
          icon: SvgPicture.asset(Assets.assetsImagesNotification),
        ),
      ],
    );
  }
}
