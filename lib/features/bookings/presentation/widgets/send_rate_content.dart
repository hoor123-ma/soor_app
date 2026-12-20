import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/localization_extension.dart';
import 'rating_item.dart';

class SendRateContent extends StatefulWidget {
  final Map<String, int> ratings;

  const SendRateContent({super.key, required this.ratings});

  @override
  State<SendRateContent> createState() => _SendRateContentState();
}

class _SendRateContentState extends State<SendRateContent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RatingItem(
          title: context.l10n.appearance,
          rating: widget.ratings["appearance"]!,
          onRatingChanged: (value) {
            setState(() {
              widget.ratings["appearance"] = value;
            });
          },
        ),
        Gap(10),
        RatingItem(
          title: context.l10n.punctuality,
          rating: widget.ratings['punctuality']!,
          onRatingChanged: (value) {
            setState(() {
              widget.ratings['punctuality'] = value;
            });
          },
        ),
        Gap(10),
        RatingItem(
          title: context.l10n.communicationStyle,
          rating: widget.ratings['communicationStyle']!,
          onRatingChanged: (value) {
            setState(() {
              widget.ratings['communicationStyle'] = value;
            });
          },
        ),
        Gap(10),
        RatingItem(
          title: context.l10n.securityAndTrust,
          rating: widget.ratings['securityAndTrust']!,
          onRatingChanged: (value) {
            setState(() {
              widget.ratings['securityAndTrust'] = value;
            });
          },
        ),
        Gap(10),
        RatingItem(
          title: context.l10n.overallSatisfaction,
          rating: widget.ratings['overall']!,
          onRatingChanged: (value) {
            setState(() {
              widget.ratings['overall'] = value;
            });
          },
        ),
      ],
    );
  }
}
