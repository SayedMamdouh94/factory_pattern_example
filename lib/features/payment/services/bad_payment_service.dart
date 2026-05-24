import '../models/payment_result.dart';
import '../models/payment_type.dart';
import 'payment_methods.dart';

class BadPaymentService {
  // BAD PRACTICE INTENTIONALLY:
  // This service knows all concrete payment classes.
  // Every time we add a new payment method, we must modify this class.
  // Later, we will refactor this using the Factory Pattern.
  Future<PaymentResult> processPayment({
    required PaymentType type,
    required double amount,
    required Map<String, String> data,
  }) async {
    if (type == PaymentType.card) {
      final cardPayment = CardPayment();

      return cardPayment.pay(
        amount: amount,
        cardNumber: data['cardNumber'] ?? '',
        expiryDate: data['expiryDate'] ?? '',
        cvv: data['cvv'] ?? '',
      );
    } else if (type == PaymentType.wallet) {
      final walletPayment = WalletPayment();

      return walletPayment.pay(
        amount: amount,
        phoneNumber: data['phoneNumber'] ?? '',
      );
    } else {
      final cashPayment = CashPayment();

      return cashPayment.pay(
        amount: amount,
        deliveryAddress: data['deliveryAddress'] ?? '',
      );
    }
  }
}
