import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/routes_args/success_arg.dart';
import '../../../../core/widgets/custom_button.dart';

class SuccessView extends StatelessWidget {
  final SuccessArgs successArgs;
  const SuccessView({super.key, required this.successArgs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Center(child: Image.asset(successArgs.imageUrl)),
            Spacer(),
            CustomButton(
              onPressed: () {
                context.go(successArgs.nextRoute);
              },
              title: successArgs.title,
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
