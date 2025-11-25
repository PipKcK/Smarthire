import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_datepicker.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/model/education_entry.dart';

class job_profile_education extends StatefulWidget {
  const job_profile_education({super.key});

  @override
  State<job_profile_education> createState() => _JobProfileEducationState();
}

class _JobProfileEducationState extends State<job_profile_education> {
  List<EducationEntry> educationList = [];
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    final firstEntry = EducationEntry();
    addListeners(firstEntry);
    educationList.add(firstEntry);
  }

  void addListeners(EducationEntry entry) {
    entry.instituteController.addListener(checkMandatoryFields);
    entry.startYearController.addListener(checkMandatoryFields);
    entry.endYearController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    final first = educationList.first;

    final bool filled = first.course.isNotEmpty &&
        first.board.isNotEmpty &&
        first.college.isNotEmpty &&
        first.startYearController.text.isNotEmpty &&
        first.endYearController.text.isNotEmpty;

    setState(() {
      isNextEnabled = filled;
    });
  }

  @override
  void dispose() {
    for (var entry in educationList) {
      entry.instituteController.dispose();
      entry.startYearController.dispose();
      entry.endYearController.dispose();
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
              child: Scrollbar(
                thumbVisibility: true,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText("Education Details", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                      const SizedBox(height: 4),
                      AppText("* Mandatory fields", fontWeight: 700, fontSize: 12, lineHeightPx: 16, color: AppColors.red),
                      const SizedBox(height: 8),

                      Column(
                        children: List.generate(educationList.length, (index) {
                          final entry = educationList[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText("Education ${index + 1}", fontWeight: 600, fontSize: 16, lineHeightPx: 20, color: AppColors.subhead),
                              const SizedBox(height: 6),
                              app_dropdown_button(
                                header: "Course/Degree Name *",
                                options: ["Graduate", "Post Graduate", "Diploma", "Other"],
                                value: entry.course,
                                onChanged: (selected) => setState(() {
                                  entry.course = selected;
                                  checkMandatoryFields();
                                }),

                              ),
                              const SizedBox(height: 6),
                              app_dropdown_button(
                                header: "Board *",
                                options: ["CBSE", "ICSE", "State Board", "Other"],
                                value: entry.board,
                                onChanged: (selected) => setState(() {
                                  entry.course = selected;
                                  checkMandatoryFields();
                                }),

                              ),
                              const SizedBox(height: 6),
                              app_dropdown_button(
                                header: "Institute/College Name *",
                                options: ["Delhi University", "Mumbai University", "Private College", "Other"],
                                value: entry.college,
                                onChanged: (selected) => setState(() {
                                  entry.course = selected;
                                  checkMandatoryFields();
                                }),

                              ),
                              const SizedBox(height: 10),
                              AppDatePicker(
                                label: "Starting Year",
                                controller: entry.startYearController,
                                hint: "DD/MM/YYYY",
                              ),
                              const SizedBox(height: 6),
                              AppDatePicker(
                                label: "Ending Year",
                                controller: entry.endYearController,
                                hint: "DD/MM/YYYY",
                              ),
                              const SizedBox(height: 10),
                            ],
                          );
                        }),
                      ),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            final newEntry = EducationEntry();
                            addListeners(newEntry);
                            educationList.add(newEntry);
                          });
                        },
                        child: Row(
                          children: const [
                            Icon(Icons.add, color: AppColors.red),
                            SizedBox(width: 6),
                            AppText("+ ADD NEW EDUCATION", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.red),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

/*            Container(
              color: AppColors.red.withOpacity(0.3),
              height: 64,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: AppButton(
                text: "Next",
                height: 24,
                width: 320,
                paddingLR: 0,
                paddingTB: 0,
                onPressed: isNextEnabled? () => context.push('/job_profile/2/Security%20Guard') : null,

              ),
            ),*/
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
                    onPressed: () => context.push('/job_profile/1/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/2/Security%20Guard') : null,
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

class EducationEntry {
  String course;
  String board;
  String college;
  TextEditingController instituteController;
  TextEditingController startYearController;
  TextEditingController endYearController;

  EducationEntry({
    this.course = "Graduate",
    this.board = "CBSE",
    this.college = "Other",
    TextEditingController? instituteController,
    TextEditingController? startYearController,
    TextEditingController? endYearController,
  })  : instituteController = instituteController ?? TextEditingController(),
        startYearController = startYearController ?? TextEditingController(),
        endYearController = endYearController ?? TextEditingController();
}
