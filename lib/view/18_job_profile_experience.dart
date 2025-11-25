import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text_input.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/widget/app_datepicker.dart';

class job_profile_experience extends StatefulWidget {
  const job_profile_experience({super.key});

  @override
  State<job_profile_experience> createState() => _JobProfileExperienceState();
}

class _JobProfileExperienceState extends State<job_profile_experience> {
  List<ExperienceEntry> experienceList = [];
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    final firstEntry = ExperienceEntry();
    addListeners(firstEntry);
    experienceList.add(firstEntry);
  }

  void addListeners(ExperienceEntry entry) {
    entry.organizationController.addListener(checkMandatoryFields);
    entry.employeeIdController.addListener(checkMandatoryFields);
    entry.lastRankController.addListener(checkMandatoryFields);
    entry.fromDateController.addListener(checkMandatoryFields);
    entry.toDateController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    final first = experienceList.first;
    final filled = first.organizationController.text.isNotEmpty &&
        first.sector.isNotEmpty &&
        first.fromDateController.text.isNotEmpty &&
        first.toDateController.text.isNotEmpty;

    setState(() {
      isNextEnabled = filled;
    });
  }

  @override
  void dispose() {
    for (var entry in experienceList) {
      entry.dispose();
    }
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
                        AppText("Experience", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                        GestureDetector(
                          onTap: () => context.push('/job_profile/6/Security%20Guard'),
                          child: AppText("Skip for Later", fontWeight: 500, fontSize: 12, color: AppColors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Column(
                      children: List.generate(experienceList.length, (index) {
                        final entry = experienceList[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText("Experience ${index + 1}", fontWeight: 600, fontSize: 16, lineHeightPx: 20, color: AppColors.subhead),
                            const SizedBox(height: 6),
                            AppTextInput(label: "Organization *",hint: "Organization *", controller: entry.organizationController),
                            const SizedBox(height: 6),
                            app_dropdown_button(
                              header: "Sector (Industry Type) *",
                              options: ["Retail", "Security", "Hospitality", "Other"],
                              value: entry.sector,
                              onChanged: (selected) => setState(() {
                                entry.sector = selected;
                                checkMandatoryFields();
                              }),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: AppTextInput(label: "Employee ID", hint: "Employee ID", controller: entry.employeeIdController),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: AppTextInput(label: "Last Rank", hint: "Last Rank", controller: entry.lastRankController),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            AppDatePicker(label: "From Date *", controller: entry.fromDateController),
                            const SizedBox(height: 6),
                            AppDatePicker(label: "To Date *", controller: entry.toDateController),
                            const SizedBox(height: 10),
                          ],
                        );
                      }),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          final newEntry = ExperienceEntry();
                          addListeners(newEntry);
                          experienceList.add(newEntry);
                        });
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.add, color: AppColors.red),
                          SizedBox(width: 6),
                          AppText("+ ADD NEW EXPERIENCE", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.red),
                        ],
                      ),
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
                    onPressed: () => context.push('/job_profile/3/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/5/Security%20Guard') : null,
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

class ExperienceEntry {
  String sector = "Retail";
  TextEditingController organizationController = TextEditingController();
  TextEditingController employeeIdController = TextEditingController();
  TextEditingController lastRankController = TextEditingController();
  TextEditingController fromDateController = TextEditingController(text: "12/12/1988");
  TextEditingController toDateController = TextEditingController(text: "12/12/1988");

  void dispose() {
    organizationController.dispose();
    employeeIdController.dispose();
    lastRankController.dispose();
    fromDateController.dispose();
    toDateController.dispose();
  }
}