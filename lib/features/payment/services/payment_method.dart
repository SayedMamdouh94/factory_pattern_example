import 'package:factory_pattern_example/features/payment/models/payment_result.dart';

abstract class PaymentMethod {
  Future<PaymentResult> pay({
    required double amount,
    required Map<String, String> data,  
  });
}

