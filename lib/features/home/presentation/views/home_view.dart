import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../widgets/clients_reviews_section.dart';
import '../widgets/current_booking_section.dart';
import '../widgets/custom_home_app_bar.dart';
import '../widgets/discount_on_first_order.dart';
import '../widgets/services_section.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.symmetric(horizontal: 8),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomHomeAppBar(),
            DiscountOnFirstOrder(),
            Gap(20),
            ServicesSection(),
            Gap(20),
            CurrentBookingSection(),
            Gap(20),
            ClientsReviewsSection(),
          ],
        ),
      ),
    );
  }
}
