import 'package:factory_pattern_example/features/payment/services/bad_payment_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_primary_button.dart';
import '../../cubit/payment_cubit.dart';
import '../../cubit/payment_state.dart';
import '../../models/payment_type.dart';
import '../pages/payment_result_page.dart';
import '../widgets/card_payment_form.dart';
import '../widgets/cash_payment_form.dart';
import '../widgets/payment_header_card.dart';
import '../widgets/wallet_payment_form.dart';

class PaymentPage extends StatefulWidget {
  final PaymentType paymentType;
  final double amount;

  const PaymentPage({
    super.key,
    required this.paymentType,
    required this.amount,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryDateController.dispose();
    _cvvController.dispose();
    _phoneNumberController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Map<String, String> _buildPaymentData() {
    return {
      'cardNumber': _cardNumberController.text,
      'expiryDate': _expiryDateController.text,
      'cvv': _cvvController.text,
      'phoneNumber': _phoneNumberController.text,
      'deliveryAddress': _addressController.text,
    };
  }

  void _onPayPressed(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    context.read<PaymentCubit>().pay(
      type: widget.paymentType,
      amount: widget.amount,
      data: _buildPaymentData(),
    );
  }

  Widget _buildFormContent() {
    if (widget.paymentType == PaymentType.card) {
      return CardPaymentForm(
        cardNumberController: _cardNumberController,
        expiryDateController: _expiryDateController,
        cvvController: _cvvController,
      );
    } else if (widget.paymentType == PaymentType.wallet) {
      return WalletPaymentForm(phoneNumberController: _phoneNumberController);
    } else {
      return CashPaymentForm(addressController: _addressController);
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonLabel = widget.paymentType == PaymentType.cash
        ? 'Place Order'
        : 'Pay ${widget.amount.toStringAsFixed(0)} EGP';

    return BlocProvider(
      create: (_) => PaymentCubit(BadPaymentService()),
      child: Scaffold(
        appBar: AppBar(title: Text(widget.paymentType.title)),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: BlocConsumer<PaymentCubit, PaymentState>(
              listener: (context, state) {
                if (state is PaymentSuccess) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentResultPage(result: state.result),
                    ),
                  );
                } else if (state is PaymentFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                final isLoading = state is PaymentLoading;
                return Column(
                  children: [
                    PaymentHeaderCard(
                      paymentType: widget.paymentType,
                      amount: widget.amount,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Form(key: _formKey, child: _buildFormContent()),
                    ),
                    const SizedBox(height: 20),
                    AppPrimaryButton(
                      label: buttonLabel,
                      onPressed: isLoading
                          ? null
                          : () => _onPayPressed(context),
                      isLoading: isLoading,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
