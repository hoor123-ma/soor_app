import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_args/success_arg.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_logo.dart';
import '../../../../core/widgets/custom_password_field.dart';
import '../widgets/custom_phone_verification_app_bar.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  @override
  void initState() {
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            CustomArrowBack(),
            Gap(20),
            CustomLogo(),
            Gap(20),
            Text(context.l10n.resetPassword, style: context.bold24White),
            Gap(20),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.password, style: context.medium14White),
                  Gap(8),
                  CustomPasswordField(
                    hintText: "*********",
                    controller: _passwordController,

                    validator: (value) => AppValidators.validatePassword(
                      value,
                      context.l10n.passwordRequired,
                      context.l10n.passwordInvalid,
                    ),
                  ),
                  Gap(10),
                  Text(
                    context.l10n.confirmPassword,
                    style: context.medium14White,
                  ),
                  Gap(8),
                  CustomPasswordField(
                    hintText: "*********",
                    controller: _confirmPasswordController,

                    validator: (value) => AppValidators.validateConfirmPassword(
                      value,
                      _passwordController.text,
                      context.l10n.confirmPasswordRequired,
                      context.l10n.passwordMismatch,
                    ),
                  ),
                ],
              ),
            ),
            Gap(25),
            CustomButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.go(
                    RoutesNames.successView,
                    extra: SuccessArgs(
                      imageUrl: Assets.assetsImagesChangePasswordSuccess,
                      title: context.l10n.login,
                      nextRoute: RoutesNames.loginView,
                    ),
                  );
                }
              },
              title: context.l10n.save,
            ),
          ],
        ),
      ),
    );
  }
}
