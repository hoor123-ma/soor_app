import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import 'more_item.dart';

class MoreContent extends StatelessWidget {
  const MoreContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MoreItem(
          svgIconUrl: Assets.assetsImagesLanguageIcon,
          title: context.l10n.language,
          onPressed: () {},
          value: context.l10n.english,
        ),
        Gap(5),
        MoreItem(
          svgIconUrl: Assets.assetsImagesChatIcon,
          title: context.l10n.conversations,
          onPressed: () {
            context.push(RoutesNames.allChatsView);
          },
        ),
        Gap(5),
        MoreItem(
          svgIconUrl: Assets.assetsImagesConditionsIcon,
          title: context.l10n.termsAndConditions,
          onPressed: () {
            context.push(RoutesNames.termsAndConditionsView);
          },
        ),
        Gap(5),
        MoreItem(
          svgIconUrl: Assets.assetsImagesLogoutIcon,
          title: context.l10n.logout,
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return LogoutDialog();
              },
            );
          },
        ),
      ],
    );
  }
}

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.black,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.logoutConfirmation, style: context.regular16White),
          Gap(20),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  onPressed: () {},
                  title: context.l10n.yes,
                  titleColor: AppColors.white,
                  backgroungColor: Colors.red,
                ),
              ),
              Gap(10),
              Expanded(
                child: CustomButton(
                  onPressed: () {
                    context.pop();
                  },
                  title: context.l10n.no,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
