import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/language_chip.dart';
import 'package:smarthire/widget/app_button.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _controllers =
  List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
  List.generate(4, (_) => FocusNode());

  bool _isOtpComplete = false;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  void _handleChange(String value, int index) {
    // Move focus forward/backward
    if (value.isNotEmpty && index < _focusNodes.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    // Check if all 4 digits are filled
    final code = _otp;
    final isComplete = RegExp(r'^\d{4}$').hasMatch(code);

    if (isComplete != _isOtpComplete) {
      setState(() {
        _isOtpComplete = isComplete;
      });
    }
  }

  InputDecoration _otpInputDecoration(BuildContext context) {
    return InputDecoration(
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(width: 1.8, color: Colors.teal),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(width: 1.8, color: Colors.teal),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          width: 2,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildOtpBox(BuildContext context, int index) {
    return SizedBox(
      width: 48,
      height: 62,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        autofocus: index == 0,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
        style: const TextStyle(fontSize: 22),
        decoration: _otpInputDecoration(context).copyWith(
          counterText: '',
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
        onChanged: (value) => _handleChange(value, index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Align(alignment: Alignment.centerRight, child: const LanguageChip(),),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Header
                Container(
                  width: 360,
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      AppText(
                        'OTP Verification',
                        fontWeight: 600,
                        fontSize: 30,
                        lineHeightPx: 40,
                        color: AppColors.subhead,
                      ),
                      SizedBox(height: 10),
                      AppText(
                        'Enter the 4 digit code sent to',
                        fontSize: 15,
                        fontWeight: 500,
                        lineHeightPx: 24,
                        color: AppColors.subtext,
                      ),
                      AppText(
                        '+91-9999999999',
                        fontSize: 15,
                        fontWeight: 500,
                        lineHeightPx: 24,
                        color: AppColors.subtext,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // OTP boxes
                Container(
                  width: 360,
                  height: 100,
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: List.generate(
                      4,
                          (i) => Padding(
                        padding: EdgeInsets.only(right: i == 3 ? 0 : 12),
                        child: _buildOtpBox(context, i),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 80),

                // Verify button (disabled until 4 digits entered)
                Container(
                  width: 360,
                  padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
                  child: AppButton(height: 44, width: 320, text: 'Verify',
                    onPressed: _isOtpComplete ? () => context.go('/profile-introduction') : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
