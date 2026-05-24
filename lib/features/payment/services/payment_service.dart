import 'package:factory_pattern_example/features/payment/services/payment_factory.dart';

import '../models/payment_result.dart';
import '../models/payment_type.dart';

class PaymentService {
  Future<PaymentResult> processPayment({
    required PaymentType type,
    required double amount,
    required Map<String, String> data,
  }) {
    final paymentMethod = PaymentFactory.createPaymentMethod(type);

    return paymentMethod.pay(amount: amount, data: data);
  }
}
