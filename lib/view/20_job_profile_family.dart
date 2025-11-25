
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text_input.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/widget/app_datepicker.dart';

class job_profile_family extends StatefulWidget {
  const job_profile_family({super.key});

  @override
  State<job_profile_family> createState() => _JobProfileFamilyState();
}

class _JobProfileFamilyState extends State<job_profile_family> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController aadharController = TextEditingController();
  final TextEditingController voterController = TextEditingController();
  final TextEditingController nomineePercentController = TextEditingController();

  String relation = "";
  bool isDependent = false;
  bool isNominee = false;
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    nameController.addListener(checkMandatoryFields);
    dobController.addListener(checkMandatoryFields);
    nomineePercentController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    final filled = nameController.text.isNotEmpty &&
        relation.isNotEmpty;

    setState(() {
      isNextEnabled = filled;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    dobController.dispose();
    aadharController.dispose();
    voterController.dispose();
    nomineePercentController.dispose();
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
                        AppText("Family Detail", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                        GestureDetector(
                          onTap: () => context.push('/job_profile/8/Security%20Guard'),
                          child: AppText("Skip for Later", fontWeight: 500, fontSize: 12, color: AppColors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    AppTextInput(label: "Name *", hint: "Name *", controller: nameController),
                    const SizedBox(height: 6),
/*                    app_dropdown_button(
                      header: "City *",
                      options: cities,
                      value: selectedCity.isNotEmpty ? selectedCity : cities.first,
                      onChanged: (val) => setState(() {
                        selectedCity = val;
                      }),
                    ),*/
                    app_dropdown_button(
                      header: "Relation *",
                      options: ["Father", "Mother", "Spouse", "Sibling", "Child", "Other"],
                      value: "Father",
                      onChanged: (selected) => setState(() { relation = selected; checkMandatoryFields();}),
                    ),
                    const SizedBox(height: 6),
                    AppDatePicker(label: "Date of Birth", controller: dobController, hint: "DD/MM/YYYY"),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Aadhar Card No.", hint: "Aadhar Card No.", controller: aadharController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Voter ID", hint: "Voter ID", controller: voterController),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Checkbox(
                          value: isDependent,
                          onChanged: (val) => setState(() => isDependent = val ?? false),
                        ),
                        AppText("Dependent", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                        const SizedBox(width: 20),
                        Checkbox(
                          value: isNominee,
                          onChanged: (val) => setState(() => isNominee = val ?? false),
                        ),
                        AppText("Nominee", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                        const SizedBox(width: 10),
                        if (isNominee)
                          SizedBox(
                            width: 80,
                            child: AppTextInput(label: "%", hint: "%", controller: nomineePercentController),
                          ),
                      ],
                    ),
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
                    onPressed: () => context..push('/job_profile/5/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/7/Security%20Guard') : null,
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