import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/payment_type.dart';
import '../services/bad_payment_service.dart';
import 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  final BadPaymentService _paymentService;

  PaymentCubit(this._paymentService) : super(PaymentInitial());

  Future<void> pay({
    required PaymentType type,
    required double amount,
    required Map<String, String> data,
  }) async {
    emit(PaymentLoading());
    try {
      final result = await _paymentService.processPayment(
        type: type,
        amount: amount,
        data: data,
      );
      emit(PaymentSuccess(result));
    } catch (e) {
      emit(PaymentFailure(e.toString()));
    }
  }
}
