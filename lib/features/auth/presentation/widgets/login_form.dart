import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_password_field.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import 'forget_password.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  TextEditingController? get _passwordController => null;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _nameController = TextEditingController();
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
            controller: _phoneController,
            hintText: "+966 000 000 00",
            isPhone: true,
            validator: (value) => AppValidators.validatePhone(
              value,
              context.l10n.phoneRequired,
              context.l10n.phoneInvalid,
            ),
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
          SizedBox(height: 20),
          ForgetPassword(),
          SizedBox(height: 20),
          CustomButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                context.go(RoutesNames.mainLayoutView);
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(context.l10n.login),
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
