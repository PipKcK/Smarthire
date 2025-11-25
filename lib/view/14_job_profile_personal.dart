import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_text_input.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_option_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/view/13_job_profile.dart';


class job_profile_personal extends StatefulWidget {
  const job_profile_personal({super.key});
  @override
  State<job_profile_personal> createState() => _JobProfilePersonalState();
}

class _JobProfilePersonalState extends State<job_profile_personal> {

  final TextEditingController aadharController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController middleNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  String gender = "Male";
  String maritalStatus = "Single";
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    aadharController.addListener(checkMandatoryFields);
    firstNameController.addListener(checkMandatoryFields);
    lastNameController.addListener(checkMandatoryFields);
    mobileController.addListener(checkMandatoryFields);
    dobController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    setState(() {
      isNextEnabled = aadharController.text.isNotEmpty &&
          firstNameController.text.isNotEmpty &&
          lastNameController.text.isNotEmpty &&
          mobileController.text.isNotEmpty &&
          dobController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    aadharController.dispose();
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    mobileController.dispose();
    dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: AppColors.debugColor.withOpacity(0.3),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Scrollbar(
                thumbVisibility: true,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText("Personal Details", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                      const SizedBox(height: 4),
                      AppText("* Mandatory fields", fontWeight: 700, fontSize: 12, lineHeightPx: 16, color: AppColors.red),
                      const SizedBox(height: 8),

                      // Inputs
                      AppTextInput(label: "Aadhar Number", hint: "3102 2568 2658", isMandatory: true, controller: aadharController),
                      const SizedBox(height: 6),
                      AppTextInput(label: "First Name", hint: "Ram", isMandatory: true, controller: firstNameController),
                      const SizedBox(height: 6),
                      AppTextInput(label: "Middle Name", hint: "Mohan", isMandatory: false, controller: middleNameController),
                      const SizedBox(height: 6),
                      AppTextInput(label: "Last Name", hint: "Malik", isMandatory: true, controller: lastNameController),
                      const SizedBox(height: 6),

                      AppText("Gender *", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.subhead),
                      const SizedBox(height: 4),
                      SelectableButtonGroup(
                        options: ["Male", "Female", "Other"],
                        initialValue: gender,
                        onSelected: (value) {
                          setState(() => gender = value);
                        },
                      ),
                      const SizedBox(height: 10),

                      AppText("Mobile *", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.subhead),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            width: 64,
                            height: 47,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Center(child: Text("+91")),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: mobileController,
                              decoration: const InputDecoration(
                                labelText: "Mobile Number *",
                                hintText: "9999 999 900",
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      AppText("Date Of Birth", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.subhead),
                      const SizedBox(height: 4),
                      TextField(
                        controller: dobController,
                        decoration: const InputDecoration(
                          labelText: "Date of Birth",
                          hintText: "19/08/1997",
                          suffixIcon: Icon(Icons.calendar_today),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 4),

                      app_dropdown_button(
                        header: "Marital Status",
                        options: ["Single", "Married", "Other"],
                        value: maritalStatus,
                        onChanged: (selected) => setState(() => maritalStatus = selected),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Button
            Container(
              //color: AppColors.red.withOpacity(0.3),
              height: 64,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: AppButton(
                text: "Next",
                height: 24,
                width: 320,
                paddingLR: 0,
                paddingTB: 0,
                onPressed: isNextEnabled? () => context.push('/job_profile/1/Security%20Guard') : null,

              ),
            ),
          ],
        ),
      ),
    );
  }
}

//child: AppButton(text: "Next", onPressed: () => context.go('/job_profile/1/Security%20Guard'),),