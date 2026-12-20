import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../bookings/presentation/views/bookings_view.dart';
import '../../../home/presentation/views/home_view.dart';
import '../../../more/presentation/views/more_view.dart';
import '../../../services/presentation/views/services_view.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final List<Widget> screens = [
    HomeView(),
    ServicesView(),
    BookingsView(),
    MoreView(),
  ];
  int currentIndex = 0;
  Widget buildIcon(String asset, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SvgPicture.asset(
        asset,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.darkGreyBorder)),
          color: AppColors.black,
          boxShadow: [
            BoxShadow(
              color: Color(0xff111827).withAlpha(6),
              blurRadius: 15,
              spreadRadius: 2,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.black,
          enableFeedback: false,
          selectedItemColor: AppColors.secondary,
          unselectedItemColor: AppColors.white,
          selectedLabelStyle: context.medium12Secondary,
          unselectedLabelStyle: context.medium12White,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: buildIcon(
                Assets.assetsImagesHomeIconOutlined,
                AppColors.white,
              ),
              activeIcon: buildIcon(
                Assets.assetsImagesHomeIconFilled,
                AppColors.secondary,
              ),
              label: context.l10n.home,
            ),
            BottomNavigationBarItem(
              icon: buildIcon(Assets.assetsImagesZapStroke, AppColors.white),
              activeIcon: buildIcon(
                Assets.assetsImagesZapFilled,
                AppColors.secondary,
              ),
              label: context.l10n.services,
            ),
            BottomNavigationBarItem(
              icon: buildIcon(
                Assets.assetsImagesCalendarCheck,
                AppColors.white,
              ),
              activeIcon: buildIcon(
                Assets.assetsImagesCalendarCheck,
                AppColors.secondary,
              ),
              label: context.l10n.bookings,
            ),
            BottomNavigationBarItem(
              icon: buildIcon(Assets.assetsImagesMoreIcon, AppColors.white),
              activeIcon: buildIcon(
                Assets.assetsImagesMoreIcon,
                AppColors.secondary,
              ),
              label: context.l10n.more,
            ),
          ],
        ),
      ),
    );
  }
}
