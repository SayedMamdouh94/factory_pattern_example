enum PaymentType { card, wallet, cash }

extension PaymentTypeText on PaymentType {
  String get title {
    switch (this) {
      case PaymentType.card:
        return 'Credit Card';
      case PaymentType.wallet:
        return 'Mobile Wallet';
      case PaymentType.cash:
        return 'Cash on Delivery';
    }
  }

  String get subtitle {
    switch (this) {
      case PaymentType.card:
        return 'Pay securely using your bank card';
      case PaymentType.wallet:
        return 'Pay using your mobile wallet number';
      case PaymentType.cash:
        return 'Pay when your order arrives';
    }
  }
}
