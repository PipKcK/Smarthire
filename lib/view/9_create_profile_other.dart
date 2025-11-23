import 'dart:io';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/view/10_job_appy_start.dart';


class CreateProfileOther extends StatefulWidget {
  const CreateProfileOther({super.key});
  @override
  State<CreateProfileOther> createState() => _CreateProfileOtherState();
}

class _CreateProfileOtherState extends State<CreateProfileOther> {
  // Mandatory dropdown selections
  String qualification = "Graduate";
  String passingYear = "1998";
  String state = "Uttar Pradesh";
  String? location;
  String? skill;
  // Mandatory text field controller
  final TextEditingController esiController = TextEditingController();
  // Optional field
  final TextEditingController uanController = TextEditingController();
  // Working status
  bool isWorking = true;
  bool isNextEnabled = false;

  @override
  void initState() {
  super.initState();
  esiController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
  setState(() {
    isNextEnabled = esiController.text.isNotEmpty;
  });
  }

  @override
  void dispose() {
    esiController.dispose();
    uanController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText("Personal Details", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                    const SizedBox(height: 4),
                    AppText("* Mandatory fields", fontWeight: 700, fontSize: 12, lineHeightPx: 16, color: AppColors.red),
                    const SizedBox(height: 16),

                    app_dropdown_button (header: "Qualification", options: ["Graduate", "Postgraduate", "Diploma"],
                      value: qualification,
                      onChanged: (selected) => setState(() => qualification = selected),
                    ),

/*
                    const Text("Qualification *"),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: qualification,
                      items: const [
                        DropdownMenuItem(value: "Graduate", child: Text("Graduate")),
                        DropdownMenuItem(value: "Postgraduate", child: Text("Postgraduate")),
                        DropdownMenuItem(value: "Diploma", child: Text("Diploma")),
                      ],
                      onChanged: (value) => setState(() => qualification = value!),
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),
*/
                    const SizedBox(height: 12),
                    const Text("Passing Year *"),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: passingYear,
                      items: List.generate(30, (i) {
                        final year = (1990 + i).toString();
                        return DropdownMenuItem(value: year, child: Text(year));
                      }),
                      onChanged: (value) => setState(() => passingYear = value!),
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),

                    const SizedBox(height: 24),
                    const Text("State *"),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: state,
                      items: const [
                        DropdownMenuItem(value: "Uttar Pradesh", child: Text("Uttar Pradesh")),
                        DropdownMenuItem(value: "Delhi", child: Text("Delhi")),
                        DropdownMenuItem(value: "Haryana", child: Text("Haryana")),
                      ],
                      onChanged: (value) => setState(() => state = value!),
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),

                    const SizedBox(height: 12),
                    const Text("Location *"),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: location,
                      hint: const Text("Select"),
                      items: const [
                        DropdownMenuItem(value: "Noida", child: Text("Noida")),
                        DropdownMenuItem(value: "Gurgaon", child: Text("Gurgaon")),
                        DropdownMenuItem(value: "New Delhi", child: Text("New Delhi")),
                      ],
                      onChanged: (value) => setState(() => location = value),
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),

                    const SizedBox(height: 8),
                    const Text("Location near by your current city"),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        locationChip("Noida"),
                        locationChip("Gurgaon"),
                        locationChip("New Delhi"),
                      ],
                    ),

                    const SizedBox(height: 24),
                    const Text("Skills *"),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: skill,
                      hint: const Text("Select"),
                      items: const [
                        DropdownMenuItem(value: "Flutter", child: Text("Flutter")),
                        DropdownMenuItem(value: "Android", child: Text("Android")),
                        DropdownMenuItem(value: "UI/UX", child: Text("UI/UX")),
                      ],
                      onChanged: (value) => setState(() => skill = value),
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),

                    const SizedBox(height: 24),
                    const Text("Are you currently working?"),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        radioOption("Yes", true),
                        radioOption("No", false),
                      ],
                    ),

                    const SizedBox(height: 24),
                    const Text("UAN No."),
                    const SizedBox(height: 4),
                    TextField(
                      controller: uanController,
                      decoration: const InputDecoration(
                        hintText: "Enter here",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),
                    const Text("ESI No. *"),
                    const SizedBox(height: 4),
                    TextField(
                      controller: esiController,
                      decoration: const InputDecoration(
                        hintText: "Enter here",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 80), // Spacer to avoid overlap with bottom button
                  ],
                ),
              ),
            ),

            // Fixed bottom button
            Container(

              color: AppColors.red.withOpacity(0.3),
              height: 64,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              child: AppButton(
                text: "Create",
                height: 24,
                width: 320,
                paddingLR: 0,
                paddingTB: 0,
                onPressed: isNextEnabled
                    ? () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => SmarthireDashboard()),
                ) : null,

              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget locationChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label),
    );
  }

  Widget radioOption(String label, bool value) {
    return Row(
      children: [
        Radio<bool>(
          value: value,
          groupValue: isWorking,
          onChanged: (val) => setState(() => isWorking = val!),
          activeColor: Colors.red,
        ),
        Text(label),
      ],
    );
  }
}


