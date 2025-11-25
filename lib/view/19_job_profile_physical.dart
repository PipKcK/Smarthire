
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text_input.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';

class job_profile_physical extends StatefulWidget {
  const job_profile_physical({super.key});

  @override
  State<job_profile_physical> createState() => _JobProfilePhysicalState();
}

class _JobProfilePhysicalState extends State<job_profile_physical> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController chestController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  String heightUnit = "CM";
  String chestUnit = "CM";

  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    heightController.addListener(checkMandatoryFields);
    chestController.addListener(checkMandatoryFields);
    weightController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    final filled = heightController.text.isNotEmpty &&
        chestController.text.isNotEmpty &&
        weightController.text.isNotEmpty;

    setState(() {
      isNextEnabled = filled;
    });
  }

  @override
  void dispose() {
    heightController.dispose();
    chestController.dispose();
    weightController.dispose();
    super.dispose();
  }

  Widget labeledInputWithUnit({
    required String label,
    required TextEditingController controller,
    required String unit,
    required ValueChanged<String> onUnitChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child:AppTextInput200(label: label, hint: label, txtwidth:200, controller: controller),
        ),
        const SizedBox(width: 30),
        SizedBox(
          width: 100,
          child: app_dropdown_button(
            header: "",
            options: ["CM", "INCH"],
            value: unit,
            onChanged: onUnitChanged,
          ),
        ),
      ],
    );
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
                        AppText("Physical Detail", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                        GestureDetector(
                          onTap: () => context.push('/job_profile/7/Security%20Guard'),
                          child: AppText("Skip for Later", fontWeight: 500, fontSize: 12, color: AppColors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    labeledInputWithUnit(
                      label: "Height *",
                      controller: heightController,
                      unit: heightUnit,
                      onUnitChanged: (val) => setState(() => heightUnit = val),
                    ),
                    const SizedBox(height: 6),
                    labeledInputWithUnit(
                      label: "Chest/BMI *",
                      controller: chestController,
                      unit: chestUnit,
                      onUnitChanged: (val) => setState(() => chestUnit = val),
                    ),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Weight (Kg) *", hint: "Weight (Kg) *", controller: weightController),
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
                    onPressed: () => context.push('/job_profile/4/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/6/Security%20Guard') : null,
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