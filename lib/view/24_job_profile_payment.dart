
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/widget/app_datepicker.dart';
import 'package:smarthire/widget/app_text_input.dart';

class job_profile_payment extends StatefulWidget {
  const job_profile_payment({super.key});

  @override
  State<job_profile_payment> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<job_profile_payment> {
  String selectedMethod = "";
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController validityController = TextEditingController();
  TextEditingController cvvController = TextEditingController();
  TextEditingController upiIdController = TextEditingController();

  final double totalAmount = 500.00;

  bool get isPayEnabled {
    if (selectedMethod == "card") {
      return cardNumberController.text.isNotEmpty &&
          validityController.text.isNotEmpty &&
          cvvController.text.isNotEmpty;
    } else if (selectedMethod == "upi") {
      return upiIdController.text.isNotEmpty;
    } else {
      return selectedMethod.isNotEmpty;
    }
  }

  @override
  void dispose() {
    cardNumberController.dispose();
    validityController.dispose();
    cvvController.dispose();
    upiIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText("Payment", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                    const SizedBox(height: 8),

                    AppText("Total Amount: ₹${totalAmount.toStringAsFixed(2)}", fontWeight: 600, fontSize: 16, color: AppColors.subhead),
                    const SizedBox(height: 10),

                    // Debit/Credit Card Option
                    app_dropdown_button(
                      header: "Payment Method *",
                      options: ["Debit / Credit Card", "UPI", "Net Banking", "Pay at Branch"],
                      value: selectedMethod.isNotEmpty ? selectedMethod : "Debit / Credit Card",
                      onChanged: (val) => setState(() {
                        selectedMethod = val;
                      }),
                    ),
                    const SizedBox(height: 10),

                    // Expandable Credit Card Section
                    if (selectedMethod == "Debit / Credit Card")
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Card Details", fontWeight: 600, fontSize: 14, color: AppColors.subhead),
                          const SizedBox(height: 6),
                          AppTextInput(label: "Card Number", hint: "Card Number", controller: cardNumberController),
                          const SizedBox(height: 6),
                          AppTextInput(label: "Validity (MM/YY)", hint: "Validity (MM/YY)", controller: validityController),
                          const SizedBox(height: 6),
                          AppTextInput(label: "CVV", hint: "CVV", controller: cvvController/*, obscureText: true*/),
                        ],
                      ),

                    // Expandable UPI Section
                    if (selectedMethod == "UPI")
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("UPI ID", fontWeight: 600, fontSize: 14, color: AppColors.subhead),
                          const SizedBox(height: 6),
                          AppTextInput(label: "Enter UPI ID", hint: "Enter UPI ID", controller: upiIdController),
                        ],
                      ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // Bottom Buttons
            Container(
              //color: AppColors.red.withOpacity(0.3),
              height: 64,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppButton(
                    text: "Previous",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: () => context.pop(),
                  ),
                  AppButton(
                    text: selectedMethod == "Pay at Branch" ? "Submit Application" : "Pay Now",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isPayEnabled ? () {
                      // Handle payment logic
                    } : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}