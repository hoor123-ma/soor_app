import 'package:flutter/material.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_args/verification_arg.dart';
import '../../../../core/widgets/custom_button.dart';
import '../widgets/code_fields.dart';
import '../widgets/custom_phone_verification_app_bar.dart';
import '../widgets/resend_code.dart';

class VerificationView extends StatefulWidget {
  final VerificationArg _verificationArg;
  const VerificationView({super.key, required VerificationArg verificationArg})
    : _verificationArg = verificationArg;

  @override
  State<VerificationView> createState() => _VerificationViewState();
}

class _VerificationViewState extends State<VerificationView> {
  late final List<TextEditingController> _controllers;
  String? code;
  @override
  void initState() {
    _controllers = List.generate(5, (index) => TextEditingController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          minimum: EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              CustomArrowBack(),
              SizedBox(height: 10),
              Text(context.l10n.theVerification, style: context.bold24White),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${context.l10n.enterVerificationCode} ${widget._verificationArg.phoneNumber}",
                    style: context.medium14White,
                  ),
                ],
              ),
              SizedBox(height: 30),
              CodeFields(controllers: _controllers),
              SizedBox(height: 50),
              ResendCode(),
              SizedBox(height: 20),
              CustomButton(
                onPressed: () {
                  code = _controllers
                      .map((controller) => controller.text)
                      .join();
                  widget._verificationArg.onPressed();
                },
                title: context.l10n.verification,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }
}
