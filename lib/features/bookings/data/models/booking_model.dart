
import 'additional_time_model.dart';
import 'booking_details_model.dart';
import '../../../../core/enums/booking_status_enum.dart';
import '../../../../core/enums/payment_method_enum.dart';
import 'payment_summary_model.dart';

class BookingModel {
  final String id;
  final double totalPrice;
  final BookingDetailsModel bookingDetails;
  final PaymentSummaryModel paymentSummary;
  final BookingStatusEnum? status;
  final AdditionalTimeModel? additionalTime;

  const BookingModel({
    required this.id,
    required this.totalPrice,
    required this.bookingDetails,
    required this.paymentSummary,
    this.status,
    this.additionalTime,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      totalPrice: (json['totalPrice'] as num).toDouble(),

      bookingDetails: BookingDetailsModel.fromJson(
        json['bookingDetails'] as Map<String, dynamic>,
      ),

      paymentSummary: PaymentSummaryModel.fromJson(
        json['paymentSummary'] as Map<String, dynamic>,
      ),

      status: json['status'] == null
          ? null
          : BookingStatusEnum.values.byName(json['status'] as String),

      additionalTime: json['additionalTime'] == null
          ? null
          : AdditionalTimeModel.fromJson(
              json['additionalTime'] as Map<String, dynamic>,
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'totalPrice': totalPrice,
      'bookingDetails': bookingDetails.toJson(),
      'paymentSummary': paymentSummary.toJson(),
      'status': status?.name,
      'additionalTime': additionalTime?.toJson(),
    };
  }

  BookingModel copyWith({
    String? id,
    double? totalPrice,
    BookingDetailsModel? bookingDetails,
    PaymentMethodEnum? paymentMethod,
    PaymentSummaryModel? paymentSummary,
    BookingStatusEnum? status,
    AdditionalTimeModel? additionalTime,
  }) {
    return BookingModel(
      id: id ?? this.id,
      totalPrice: totalPrice ?? this.totalPrice,
      bookingDetails: bookingDetails ?? this.bookingDetails,
      paymentSummary: paymentSummary ?? this.paymentSummary,
      status: status ?? this.status,
      additionalTime: additionalTime ?? this.additionalTime,
    );
  }
}
