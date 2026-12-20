import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import '../../../../core/extensions/text_style_extension.dart';
import '../../data/models/client_model.dart';
import 'clients_reviews_list_view.dart';

class ClientsReviewsSection extends StatelessWidget {
  static const List<ClientReviewModel> clientsReviews = [
    ClientReviewModel(
      name: "محمد احمد ابراهيم",
      review: "خدمة ممتازة مع الالتزام فى المواعيد",
      rating: 5,
    ),
    ClientReviewModel(
      name: "محمد احمد ابراهيم",
      review: "خدمة ممتازة مع الالتزام فى المواعيد",
      rating: 4.5,
    ),
    ClientReviewModel(
      name: "محمد احمد ابراهيم",
      review: "خدمة ممتازة مع الالتزام فى المواعيد",
      rating: 2,
    ),
  ];
  const ClientsReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.clientsReviews, style: context.bold16White),
        Gap(10),
        ClientsReviewsListView(clientsReviews),
        Gap(20),
      ],
    );
  }
}
