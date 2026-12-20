import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/widgets/custom_logo.dart';
import '../widgets/create_account.dart';
import '../widgets/custom_login_app_bar.dart';
import '../widgets/login_form.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          minimum: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              CustomLoginAppBar(),
              SizedBox(height: 20),
              CustomLogo(),
              SizedBox(height: 20),
              Text(context.l10n.welcomeBack, style: context.bold24White),
              SizedBox(height: 6),
              Text(context.l10n.welcomeMessage, style: context.medium14White),
              SizedBox(height: 20),
              LoginForm(),
              SizedBox(height: MediaQuery.sizeOf(context).height / 5.5),
              CreateAccount(),
            ],
          ),
        ),
      ),
    );
  }
}
