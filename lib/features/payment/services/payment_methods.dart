import 'package:factory_pattern_example/features/payment/services/payment_method.dart';

import '../models/payment_result.dart';

String _generateTransactionId(String prefix) {
  return '$prefix-${DateTime.now().millisecondsSinceEpoch}';
}

class CardPayment implements PaymentMethod {
  @override
  Future<PaymentResult> pay({
    required double amount,
    required Map<String, String> data,
  }) async {
    final cardNumber = data['cardNumber'] ?? '';
    final expiryDate = data['expiryDate'] ?? '';
    final cvv = data['cvv'] ?? '';
    await Future.delayed(const Duration(seconds: 1));

    return PaymentResult(
      success: true,
      title: 'Payment Successful',
      message: 'Your card payment has been completed successfully.',
      transactionId: _generateTransactionId('CARD'),
      amount: amount,
      paymentMethodName: 'Credit Card',
    );
  }
}

class WalletPayment implements PaymentMethod {
  @override
  Future<PaymentResult> pay({
    required double amount,
    required Map<String, String> data,
  }) async {
    final phoneNumber = data['phoneNumber'] ?? '';
    await Future.delayed(const Duration(seconds: 1));

    return PaymentResult(
      success: true,
      title: 'Payment Successful',
      message: 'Your wallet payment has been completed successfully.',
      transactionId: _generateTransactionId('WALLET'),
      amount: amount,
      paymentMethodName: 'Mobile Wallet',
    );
  }
}

class CashPayment implements PaymentMethod {
  @override
  Future<PaymentResult> pay({
    required double amount,
    required Map<String, String> data,
  }) async {
    final deliveryAddress = data['deliveryAddress'] ?? '';
    await Future.delayed(const Duration(milliseconds: 700));

    return PaymentResult(
      success: true,
      title: 'Order Placed',
      message: 'Your order has been placed. Please pay cash on delivery.',
      transactionId: _generateTransactionId('CASH'),
      amount: amount,
      paymentMethodName: 'Cash on Delivery',
    );
  }
}
