import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../consts/assets.dart';

class CustomLogo extends StatelessWidget {
  const CustomLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(Assets.assetsImagesLogo);
  }
}
