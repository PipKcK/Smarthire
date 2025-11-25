
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_text_input.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_option_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/view/7_create_profile.dart';


Widget genderButton(String label, bool selected) {
  return Expanded(
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.red : Colors.transparent,
        border: Border.all(color: selected ? Colors.red : Colors.grey),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}

class create_profile_personal extends StatefulWidget {
  const create_profile_personal({super.key});
  @override
  State<create_profile_personal> createState() => _CreateProfilePersonalState();
}

class _CreateProfilePersonalState extends State<create_profile_personal> {
  final TextEditingController aadharController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  String maritalStatus = "Single"; // or any default value
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    aadharController.addListener(checkMandatoryFields);
    firstNameController.addListener(checkMandatoryFields);
    lastNameController.addListener(checkMandatoryFields);
    mobileController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    setState(() {
      isNextEnabled = aadharController.text.isNotEmpty &&
          firstNameController.text.isNotEmpty &&
          lastNameController.text.isNotEmpty &&
          mobileController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    aadharController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    mobileController.dispose();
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

                    // Avatar
                    Stack(
                      children: [
                        const CircleAvatar(radius: 32, backgroundColor: Colors.grey),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.red,
                            child: const Icon(Icons.edit, size: 14, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Mandatory Inputs
                    AppTextInput(label: "Aadhar Number", hint: "3102 2568 2658", isMandatory: true, controller: aadharController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "First Name", hint: "Ram", isMandatory: true, controller: firstNameController),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Middle Name", hint: "Mohan", isMandatory: false),
                    const SizedBox(height: 6),
                    AppTextInput(label: "Last Name", hint: "Malik", isMandatory: true, controller: lastNameController),
                    const SizedBox(height: 6),

                    AppText("Gender *", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.subhead),
                    const SizedBox(height: 4),
                    SelectableButtonGroup(
                      options: ["Male", "Female", "Other"],
                      initialValue: "Male",
                      onSelected: (value) {
                        print("Selected: $value");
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
                    const TextField(
                      decoration: InputDecoration(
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

            // Fixed bottom button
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
                onPressed: isNextEnabled
                    ? () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => UploadAdhaarScreen1(activeIndex: 2)),
                )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
