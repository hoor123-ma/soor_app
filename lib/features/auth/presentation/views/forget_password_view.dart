import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_args/verification_arg.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_logo.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../widgets/custom_phone_verification_app_bar.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
  }

  void _onSendPressed() {
    if (_formKey.currentState!.validate()) {
      context.push(
        RoutesNames.verificationView,
        extra: VerificationArg(
          onPressed: () {
            context.push(RoutesNames.resetPasswordView);
          },
          phoneNumber: _phoneController.text,
        ),
      );
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            CustomArrowBack(),
            Gap(20),
            CustomLogo(),
            Gap(20),
            Text(context.l10n.forgotPassword, style: context.bold24White),
            Gap(40),
            Row(
              children: [
                Text(context.l10n.phone, style: context.medium14White),
              ],
            ),
            Gap(8),
            Form(
              key: _formKey,
              child: CustomTextFormField(
                controller: _phoneController,
                hintText: "+966 000 000 00",
                validator: (value) => AppValidators.validatePhone(
                  value,
                  context.l10n.phoneRequired,
                  context.l10n.phoneInvalid,
                ),
              ),
            ),
            Gap(30),
            CustomButton(onPressed: _onSendPressed, title: context.l10n.send),
          ],
        ),
      ),
    );
  }
}
