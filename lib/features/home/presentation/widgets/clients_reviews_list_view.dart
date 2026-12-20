import 'package:flutter/material.dart';

import '../../data/models/client_model.dart';
import 'client_review_card.dart';

class ClientsReviewsListView extends StatelessWidget {
  final List<ClientReviewModel> clientsReviews;
  const ClientsReviewsListView(this.clientsReviews, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: clientsReviews.length > 5 ? 5 : clientsReviews.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: ClientReviewCard(clientReviewModel: clientsReviews[index]),
        );
      },
    );
  }
}
