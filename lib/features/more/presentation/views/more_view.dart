// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/models/user_model.dart';
import '../widgets/current_user_card.dart';
import '../widgets/more_content.dart';

class MoreView extends StatelessWidget {
  const MoreView({super.key});
  static const UserModel currentUser = UserModel(
    id: "123",
    fullName: "حور محمود",
    email: "hoor@gmail.com",
    phone: "+9661235887",
  );
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.all(8),
      child: Column(
        children: [
          Text(context.l10n.more, style: context.semiBold16White),
          Gap(20),
          CurrentUserCard(userModel: currentUser),
          Gap(20),
          MoreContent(),
        ],
      ),
    );
  }
}
