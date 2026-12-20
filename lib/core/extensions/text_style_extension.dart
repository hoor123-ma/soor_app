
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/colors/app_colors.dart';

extension TextStylesExtension on BuildContext {
  static const Color _white = Colors.white;
  static const Color _grey = Color(0xff878787);

  static final Color _blue = AppColors.blue;
  static final Color _secondary = AppColors.secondary;

  TextStyle _style(double size, FontWeight weight, Color color) {
    return TextStyle(
      fontFamily: 'IBMPlexSansArabic',
      fontSize: size.sp,
      fontWeight: weight,
      color: color,
    );
  }

  // Font Size 10
  TextStyle get regular10White => _style(10, FontWeight.w400, _white);
  TextStyle get medium10White => _style(10, FontWeight.w500, _white);
  TextStyle get semiBold10White => _style(10, FontWeight.w600, _white);
  TextStyle get bold10White => _style(10, FontWeight.w700, _white);

  TextStyle get regular10Grey => _style(10, FontWeight.w400, _grey);
  TextStyle get medium10Grey => _style(10, FontWeight.w500, _grey);
  TextStyle get semiBold10Grey => _style(10, FontWeight.w600, _grey);
  TextStyle get bold10Grey => _style(10, FontWeight.w700, _grey);

  TextStyle get regular10Secondary => _style(10, FontWeight.w400, _secondary);
  TextStyle get medium10Secondary => _style(10, FontWeight.w500, _secondary);
  TextStyle get semiBold10Secondary => _style(10, FontWeight.w600, _secondary);
  TextStyle get bold10Secondary => _style(10, FontWeight.w700, _secondary);

  TextStyle get regular10Blue => _style(10, FontWeight.w400, _blue);
  TextStyle get medium10Blue => _style(10, FontWeight.w500, _blue);
  TextStyle get semiBold10Blue => _style(10, FontWeight.w600, _blue);
  TextStyle get bold10Blue => _style(10, FontWeight.w700, _blue);

  // Font Size 12
  TextStyle get regular12White => _style(12, FontWeight.w400, _white);
  TextStyle get medium12White => _style(12, FontWeight.w500, _white);
  TextStyle get semiBold12White => _style(12, FontWeight.w600, _white);
  TextStyle get bold12White => _style(12, FontWeight.w700, _white);

  TextStyle get regular12Grey => _style(12, FontWeight.w400, _grey);
  TextStyle get medium12Grey => _style(12, FontWeight.w500, _grey);
  TextStyle get semiBold12Grey => _style(12, FontWeight.w600, _grey);
  TextStyle get bold12Grey => _style(12, FontWeight.w700, _grey);

  TextStyle get regular12Secondary => _style(12, FontWeight.w400, _secondary);
  TextStyle get medium12Secondary => _style(12, FontWeight.w500, _secondary);
  TextStyle get semiBold12Secondary => _style(12, FontWeight.w600, _secondary);
  TextStyle get bold12Secondary => _style(12, FontWeight.w700, _secondary);

  TextStyle get regular12Blue => _style(12, FontWeight.w400, _blue);
  TextStyle get medium12Blue => _style(12, FontWeight.w500, _blue);
  TextStyle get semiBold12Blue => _style(12, FontWeight.w600, _blue);
  TextStyle get bold12Blue => _style(12, FontWeight.w700, _blue);

  // Font Size 14
  TextStyle get regular14White => _style(14, FontWeight.w400, _white);
  TextStyle get medium14White => _style(14, FontWeight.w500, _white);
  TextStyle get semiBold14White => _style(14, FontWeight.w600, _white);
  TextStyle get bold14White => _style(14, FontWeight.w700, _white);

  TextStyle get regular14Grey => _style(14, FontWeight.w400, _grey);
  TextStyle get medium14Grey => _style(14, FontWeight.w500, _grey);
  TextStyle get semiBold14Grey => _style(14, FontWeight.w600, _grey);
  TextStyle get bold14Grey => _style(14, FontWeight.w700, _grey);

  TextStyle get regular14Secondary => _style(14, FontWeight.w400, _secondary);
  TextStyle get medium14Secondary => _style(14, FontWeight.w500, _secondary);
  TextStyle get semiBold14Secondary => _style(14, FontWeight.w600, _secondary);
  TextStyle get bold14Secondary => _style(14, FontWeight.w700, _secondary);

  TextStyle get regular14Blue => _style(14, FontWeight.w400, _blue);
  TextStyle get medium14Blue => _style(14, FontWeight.w500, _blue);
  TextStyle get semiBold14Blue => _style(14, FontWeight.w600, _blue);
  TextStyle get bold14Blue => _style(14, FontWeight.w700, _blue);

  // Font Size 16
  TextStyle get regular16White => _style(16, FontWeight.w400, _white);
  TextStyle get medium16White => _style(16, FontWeight.w500, _white);
  TextStyle get semiBold16White => _style(16, FontWeight.w600, _white);
  TextStyle get bold16White => _style(16, FontWeight.w700, _white);

  TextStyle get regular16Grey => _style(16, FontWeight.w400, _grey);
  TextStyle get medium16Grey => _style(16, FontWeight.w500, _grey);
  TextStyle get semiBold16Grey => _style(16, FontWeight.w600, _grey);
  TextStyle get bold16Grey => _style(16, FontWeight.w700, _grey);

  TextStyle get regular16Secondary => _style(16, FontWeight.w400, _secondary);
  TextStyle get medium16Secondary => _style(16, FontWeight.w500, _secondary);
  TextStyle get semiBold16Secondary => _style(16, FontWeight.w600, _secondary);
  TextStyle get bold16Secondary => _style(16, FontWeight.w700, _secondary);

  TextStyle get regular16Blue => _style(16, FontWeight.w400, _blue);
  TextStyle get medium16Blue => _style(16, FontWeight.w500, _blue);
  TextStyle get semiBold16Blue => _style(16, FontWeight.w600, _blue);
  TextStyle get bold16Blue => _style(16, FontWeight.w700, _blue);

  // Font Size 18
  TextStyle get regular18White => _style(18, FontWeight.w400, _white);
  TextStyle get medium18White => _style(18, FontWeight.w500, _white);
  TextStyle get semiBold18White => _style(18, FontWeight.w600, _white);
  TextStyle get bold18White => _style(18, FontWeight.w700, _white);

  TextStyle get regular18Grey => _style(18, FontWeight.w400, _grey);
  TextStyle get medium18Grey => _style(18, FontWeight.w500, _grey);
  TextStyle get semiBold18Grey => _style(18, FontWeight.w600, _grey);
  TextStyle get bold18Grey => _style(18, FontWeight.w700, _grey);

  TextStyle get regular18Secondary => _style(18, FontWeight.w400, _secondary);
  TextStyle get medium18Secondary => _style(18, FontWeight.w500, _secondary);
  TextStyle get semiBold18Secondary => _style(18, FontWeight.w600, _secondary);
  TextStyle get bold18Secondary => _style(18, FontWeight.w700, _secondary);

  TextStyle get regular18Blue => _style(18, FontWeight.w400, _blue);
  TextStyle get medium18Blue => _style(18, FontWeight.w500, _blue);
  TextStyle get semiBold18Blue => _style(18, FontWeight.w600, _blue);
  TextStyle get bold18Blue => _style(18, FontWeight.w700, _blue);

  // Font Size 20
  TextStyle get regular20White => _style(20, FontWeight.w400, _white);
  TextStyle get medium20White => _style(20, FontWeight.w500, _white);
  TextStyle get semiBold20White => _style(20, FontWeight.w600, _white);
  TextStyle get bold20White => _style(20, FontWeight.w700, _white);

  TextStyle get regular20Grey => _style(20, FontWeight.w400, _grey);
  TextStyle get medium20Grey => _style(20, FontWeight.w500, _grey);
  TextStyle get semiBold20Grey => _style(20, FontWeight.w600, _grey);
  TextStyle get bold20Grey => _style(20, FontWeight.w700, _grey);

  TextStyle get regular20Secondary => _style(20, FontWeight.w400, _secondary);
  TextStyle get medium20Secondary => _style(20, FontWeight.w500, _secondary);
  TextStyle get semiBold20Secondary => _style(20, FontWeight.w600, _secondary);
  TextStyle get bold20Secondary => _style(20, FontWeight.w700, _secondary);

  TextStyle get regular20Blue => _style(20, FontWeight.w400, _blue);
  TextStyle get medium20Blue => _style(20, FontWeight.w500, _blue);
  TextStyle get semiBold20Blue => _style(20, FontWeight.w600, _blue);
  TextStyle get bold20Blue => _style(20, FontWeight.w700, _blue);

  // Font Size 22
  TextStyle get regular22White => _style(22, FontWeight.w400, _white);
  TextStyle get medium22White => _style(22, FontWeight.w500, _white);
  TextStyle get semiBold22White => _style(22, FontWeight.w600, _white);
  TextStyle get bold22White => _style(22, FontWeight.w700, _white);

  TextStyle get regular22Grey => _style(22, FontWeight.w400, _grey);
  TextStyle get medium22Grey => _style(22, FontWeight.w500, _grey);
  TextStyle get semiBold22Grey => _style(22, FontWeight.w600, _grey);
  TextStyle get bold22Grey => _style(22, FontWeight.w700, _grey);

  TextStyle get regular22Secondary => _style(22, FontWeight.w400, _secondary);
  TextStyle get medium22Secondary => _style(22, FontWeight.w500, _secondary);
  TextStyle get semiBold22Secondary => _style(22, FontWeight.w600, _secondary);
  TextStyle get bold22Secondary => _style(22, FontWeight.w700, _secondary);

  TextStyle get regular22Blue => _style(22, FontWeight.w400, _blue);
  TextStyle get medium22Blue => _style(22, FontWeight.w500, _blue);
  TextStyle get semiBold22Blue => _style(22, FontWeight.w600, _blue);
  TextStyle get bold22Blue => _style(22, FontWeight.w700, _blue);

  // Font Size 24
  TextStyle get regular24White => _style(24, FontWeight.w400, _white);
  TextStyle get medium24White => _style(24, FontWeight.w500, _white);
  TextStyle get semiBold24White => _style(24, FontWeight.w600, _white);
  TextStyle get bold24White => _style(24, FontWeight.w700, _white);

  TextStyle get regular24Grey => _style(24, FontWeight.w400, _grey);
  TextStyle get medium24Grey => _style(24, FontWeight.w500, _grey);
  TextStyle get semiBold24Grey => _style(24, FontWeight.w600, _grey);
  TextStyle get bold24Grey => _style(24, FontWeight.w700, _grey);

  TextStyle get regular24Secondary => _style(24, FontWeight.w400, _secondary);
  TextStyle get medium24Secondary => _style(24, FontWeight.w500, _secondary);
  TextStyle get semiBold24Secondary => _style(24, FontWeight.w600, _secondary);
  TextStyle get bold24Secondary => _style(24, FontWeight.w700, _secondary);

  TextStyle get regular24Blue => _style(24, FontWeight.w400, _blue);
  TextStyle get medium24Blue => _style(24, FontWeight.w500, _blue);
  TextStyle get semiBold24Blue => _style(24, FontWeight.w600, _blue);
  TextStyle get bold24Blue => _style(24, FontWeight.w700, _blue);
}
