import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/language_chip.dart';

class RegistrationScreen extends StatefulWidget {
  final bool isRegister;

  const RegistrationScreen({
    super.key,
    required this.isRegister,
  });

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _phoneController = TextEditingController();
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_validateInput);
  }

  void _validateInput() {
    final text = _phoneController.text.trim();
    setState(() => _isValid = RegExp(r'^\d{10}$').hasMatch(text));
  }

  @override
  void dispose() {
    _phoneController.removeListener(_validateInput);
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleText = widget.isRegister
        ? 'Register\nwith Mobile Number'
        : 'Sign In\nwith Mobile Number';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Align(alignment: Alignment.centerRight, child: const LanguageChip(),),
      ),
      resizeToAvoidBottomInset: true,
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        titleText,
                        fontSize: 30,
                        fontWeight: 600,
                        color: AppColors.subhead,
                        lineHeightPx: 40,
                      ),
                      const SizedBox(height: 10),
                      const AppText(
                        'You will receive a digit code on this number to verify next',
                        fontSize: 15,
                        fontWeight: 500,
                        color: AppColors.subtext,
                        lineHeightPx: 24,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Mobile number field
                Container(
                  width: 360,
                  height: 100,
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const AppText(
                        'Mobile Number',
                        fontSize: 12,
                        fontWeight: 500,
                        color: AppColors.subtext,
                        lineHeightPercent: 125,
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 320,
                        height: 46,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.inpNumberBorder,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 58,
                              height: 46,
                              decoration: const BoxDecoration(
                                border: Border(
                                  right: BorderSide(
                                    color: AppColors.inpNumberBorder,
                                    width: 1.0,
                                  ),
                                ),
                              ),
                              child: const Center(
                                child: AppText(
                                  '+91',
                                  fontSize: 14,
                                  fontWeight: 700,
                                  color: AppColors.inpFieldConst,
                                  lineHeightPercent: 125,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 12),
                                child: TextField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(10),
                                  ],
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: '9999 999 999',
                                    hintStyle:
                                    TextStyle(color: Colors.black54),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Container(
                  width: 360,
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  child: AppButton(height: 44, width: 320, text: 'Send OTP',
                    onPressed: _isValid ? () => context.go('/otp-verification') : null,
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
