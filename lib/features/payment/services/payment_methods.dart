import '../models/payment_result.dart';

String _generateTransactionId(String prefix) {
  return '$prefix-${DateTime.now().millisecondsSinceEpoch}';
}

class CardPayment {
  Future<PaymentResult> pay({
    required double amount,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  }) async {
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

class WalletPayment {
  Future<PaymentResult> pay({
    required double amount,
    required String phoneNumber,
  }) async {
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

class CashPayment {
  Future<PaymentResult> pay({
    required double amount,
    required String deliveryAddress,
  }) async {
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
