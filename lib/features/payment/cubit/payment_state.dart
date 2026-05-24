import '../models/payment_result.dart';

abstract class PaymentState {}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentSuccess extends PaymentState {
  final PaymentResult result;

  PaymentSuccess(this.result);
}

class PaymentFailure extends PaymentState {
  final String message;

  PaymentFailure(this.message);
}
