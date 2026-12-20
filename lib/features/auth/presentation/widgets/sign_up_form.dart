import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_args/success_arg.dart';
import '../../../../core/routes/routes_args/verification_arg.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_password_field.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import 'custom_terms_check_box.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _nameController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _nameController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.phone, style: context.medium14White),
          const SizedBox(height: 5),
          CustomTextFormField(
            isPhone: true,
            controller: _phoneController,
            hintText: "+966 000 000 00",
            validator: (value) => AppValidators.validatePhone(
              value,
              context.l10n.phoneRequired,
              context.l10n.phoneInvalid,
            ),
          ),

          const SizedBox(height: 10),
          Text(context.l10n.email, style: context.medium14White),
          const SizedBox(height: 5),
          CustomTextFormField(
            controller: _emailController,
            hintText: context.l10n.enterEmail,
            validator: (value) => AppValidators.validateEmail(
              value,
              context.l10n.emailRequired,
              context.l10n.emailInvalid,
            ),
          ),

          const SizedBox(height: 10),
          Text(context.l10n.fullName, style: context.medium14White),
          const SizedBox(height: 5),
          CustomTextFormField(
            controller: _nameController,
            hintText: context.l10n.enterFullName,
            validator: (value) =>
                AppValidators.validateName(value, context.l10n.nameRequired),
          ),

          const SizedBox(height: 10),
          Text(context.l10n.password, style: context.medium14White),
          const SizedBox(height: 5),
          CustomPasswordField(
            controller: _passwordController,
            hintText: "*********",
            validator: (value) => AppValidators.validatePassword(
              value,
              context.l10n.passwordRequired,
              context.l10n.passwordInvalid,
            ),
          ),

          const SizedBox(height: 10),
          Text(context.l10n.confirmPassword, style: context.medium14White),
          const SizedBox(height: 5),
          CustomPasswordField(
            controller: _confirmPasswordController,
            hintText: "*********",
            validator: (value) => AppValidators.validateConfirmPassword(
              value,
              _passwordController.text,
              context.l10n.confirmPasswordRequired,
              context.l10n.passwordMismatch,
            ),
          ),
          SizedBox(height: 10),
          CustomTermsCheckbox(
            validator: (value) {
              if (value != true) {
                return context.l10n.termsRequired;
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          CustomButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                context.push(
                  RoutesNames.verificationView,
                  extra: VerificationArg(
                    onPressed: () {
                      context.go(
                        RoutesNames.successView,
                        extra: SuccessArgs(
                          imageUrl: Assets.assetsImagesCreateAccountSuccess,
                          title: context.l10n.goToHome,
                          nextRoute: RoutesNames.mainLayoutView,
                        ),
                      );
                    },
                    phoneNumber: _passwordController.text,
                  ),
                );
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(context.l10n.signUp),
                SizedBox(width: 5),
                Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
