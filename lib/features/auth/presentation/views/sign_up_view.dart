import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/widgets/custom_logo.dart';
import '../widgets/already_have_an_account.dart';
import '../widgets/sign_up_form.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          minimum: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Column(
            children: [
              SizedBox(height: 20),
              CustomLogo(),
              SizedBox(height: 20),
              Text(context.l10n.createAccount, style: context.bold24White),
              SizedBox(height: 20),
              SignUpForm(),
              SizedBox(height: 20.h),
              AlreadyHaveAnAcccount(),
            ],
          ),
        ),
      ),
    );
  }
}
