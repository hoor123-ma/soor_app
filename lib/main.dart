import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/consts/app_consts.dart';
import 'core/routes/app_router.dart';
import 'core/theme/colors/app_colors.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp.router(
        locale: Locale("ar"),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('en'), // English
          Locale('ar'), // Arabic
        ],

        debugShowCheckedModeBanner: false,
        title: 'Soor_app',
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.primary,
          fontFamily: AppConsts.fontFamily,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
