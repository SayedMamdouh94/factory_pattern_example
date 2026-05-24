class PaymentResult {
  final bool success;
  final String title;
  final String message;
  final String transactionId;
  final double amount;
  final String paymentMethodName;

  const PaymentResult({
    required this.success,
    required this.title,
    required this.message,
    required this.transactionId,
    required this.amount,
    required this.paymentMethodName,
  });
}
