import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/custom_close_icon.dart';
import '../../data/models/call_model.dart';

class CallView extends StatelessWidget {
  final CallModel callModel;
  const CallView({super.key, required this.callModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topStart,
              child: CustomCloseIcon(),
            ),
            Gap(60.h),
            Text(context.l10n.calling, style: context.regular16Blue),
            //mock reciever name
            Text("soor", style: context.medium24Grey.copyWith(fontSize: 60)),
            SvgPicture.asset(Assets.assetsImagesCallViewLogo),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: SvgPicture.asset(Assets.assetsImagesCancelIcon),
                  ),
                ),
                Expanded(
                  child: CustomCircleContainer(
                    child: Expanded(
                      child: Icon(Icons.mic, color: AppColors.white, size: 30),
                    ),
                  ),
                ),
                Expanded(
                  child: CustomCircleContainer(
                    child: Expanded(
                      child: Icon(
                        Icons.volume_up,
                        color: AppColors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}

class CustomCircleContainer extends StatelessWidget {
  final Widget child;
  const CustomCircleContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkGrey_100.withValues(alpha: .9),
        shape: BoxShape.circle,
      ),
      child: Padding(padding: const EdgeInsets.all(12), child: child),
    );
  }
}
