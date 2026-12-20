import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/consts/assets.dart';
import '../../../../core/enums/payment_method_enum.dart';
import '../../../../core/routes/routes_names.dart';
import '../../../../core/widgets/booking_details_card.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/payment_summary.dart';
import '../../data/models/booking_model.dart';
import '../widgets/buttons_section.dart';
import '../widgets/extend_time_card.dart';
import '../widgets/paymnet_method_card.dart';
import '../widgets/track_order_card.dart';

class BookingDetailsView extends StatefulWidget {
  final BookingModel bookingModel;

  const BookingDetailsView({super.key, required this.bookingModel});

  @override
  State<BookingDetailsView> createState() => _BookingDetailsViewState();
}

class _BookingDetailsViewState extends State<BookingDetailsView> {
  late BookingModel bookingModel;

  @override
  void initState() {
    super.initState();
    bookingModel = widget.bookingModel;
  }

  void updateBooking(BookingModel updatedBooking) {
    setState(() {
      bookingModel = updatedBooking;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: CustomAppBar(title: bookingModel.id)),
                  GestureDetector(
                    onTap: () => context.push(RoutesNames.allChatsView),
                    child: GestureDetector(
                      child: SvgPicture.asset(Assets.assetsImagesChattingIcon),
                    ),
                  ),
                ],
              ),
              const Gap(20),
              BookingDetailsCard(bookingModel: bookingModel),
              const Gap(10),
              PaymentMethodCard(
                paymnetMethod:
                    bookingModel.paymentSummary.paymentMethod ??
                    PaymentMethodEnum.visa,
              ),
              const Gap(10),
              if (bookingModel.additionalTime != null)
                ExtendTimeCard(bookingModel: bookingModel),
              if (bookingModel.additionalTime != null) Gap(10),
              PaymentSummary(paymentSummary: bookingModel.paymentSummary),
              const Gap(10),
              if (bookingModel.status != null)
                TrackOrderCard(bookingModel: bookingModel),
              const Gap(8),
              ButtonsSection(
                bookingModel: bookingModel,
                onBookingUpdated: updateBooking,
              ),
              const Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
