
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text_input.dart';

class job_profile_bank extends StatefulWidget {
  const job_profile_bank({super.key});

  @override
  State<job_profile_bank> createState() => _JobProfileBankState();
}

class _JobProfileBankState extends State<job_profile_bank> {
  final TextEditingController ifscController = TextEditingController(text: "231212");
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController accountController = TextEditingController(text: "231212");
  final TextEditingController confirmAccountController = TextEditingController(text: "231212");

  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    ifscController.addListener(checkMandatoryFields);
    accountController.addListener(checkMandatoryFields);
    confirmAccountController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    final filled = ifscController.text.isNotEmpty &&
        accountController.text.isNotEmpty &&
        confirmAccountController.text.isNotEmpty &&
        accountController.text == confirmAccountController.text;

    setState(() {
      isNextEnabled = filled;
    });
  }

  @override
  void dispose() {
    ifscController.dispose();
    bankNameController.dispose();
    stateController.dispose();
    accountController.dispose();
    confirmAccountController.dispose();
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText("Bank Detail", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                        GestureDetector(
                          onTap: () => context.push('/job_profile/9/Security%20Guard'),
                          child: AppText("Skip for Later", fontWeight: 500, fontSize: 12, color: AppColors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    AppTextInput(label: "IFSC Code *", hint: "IFSC Code *", controller: ifscController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Bank Name", hint: "Bank Name", controller: bankNameController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "State", hint: "State", controller: stateController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Account No. *", hint: "Account No. *", controller: accountController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Confirm Account No. *", hint: "Confirm Account No. *", controller: confirmAccountController),
                  ],
                ),
              ),
            ),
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
                    onPressed: () => context..push('/job_profile/6/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/8/Security%20Guard') : null,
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