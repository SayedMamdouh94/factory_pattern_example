import 'package:factory_pattern_example/features/payment/models/payment_type.dart';
import 'package:factory_pattern_example/features/payment/services/payment_method.dart';
import 'package:factory_pattern_example/features/payment/services/payment_methods.dart';

class PaymentFactory {
  static PaymentMethod createPaymentMethod(PaymentType type) {
    switch (type) {
      case PaymentType.card:
        return CardPayment();
      case PaymentType.wallet:
        return WalletPayment();
      case PaymentType.cash:
        return CashPayment();
    }

}
}