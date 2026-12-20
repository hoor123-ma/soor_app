
import '../../../../core/enums/payment_method_enum.dart';

class PaymentSummaryModel {
  final double orderValue;
  final double fees;
  final double total;
  final PaymentMethodEnum? paymentMethod;

  const PaymentSummaryModel({
    required this.orderValue,
    required this.fees,
    required this.total,
    this.paymentMethod,
  });

  factory PaymentSummaryModel.fromJson(Map<String, dynamic> json) {
    return PaymentSummaryModel(
      orderValue: (json['orderValue'] as num).toDouble(),
      fees: (json['fees'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] == null
          ? null
          : PaymentMethodEnum.values.byName(json['paymentMethod'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderValue': orderValue,
      'fees': fees,
      'total': total,
      'paymentMethod': paymentMethod?.name,
    };
  }

  PaymentSummaryModel copyWith({
    double? orderValue,
    double? fees,
    double? total,
    PaymentMethodEnum? paymentMethod,
  }) {
    return PaymentSummaryModel(
      orderValue: orderValue ?? this.orderValue,
      fees: fees ?? this.fees,
      total: total ?? this.total,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}
