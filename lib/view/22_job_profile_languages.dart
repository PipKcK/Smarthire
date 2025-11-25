
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';

/*
class job_profile_languages extends StatefulWidget {
  const job_profile_languages({super.key});

  @override
  State<job_profile_languages> createState() => _JobProfileLanguageState();
}

class _JobProfileLanguageState extends State<job_profile_languages> {
  List<LanguageEntry> languageList = [];
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    final firstEntry = LanguageEntry();
    languageList.add(firstEntry);
  }

  void checkMandatoryFields() {
    final first = languageList.first;
    final filled = first.language.isNotEmpty;
    setState(() {
      isNextEnabled = filled;
    });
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
                        AppText("Language", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                        GestureDetector(
                          onTap: () => context.push('/job_profile/10/Security%20Guard'),
                          child: AppText("Skip for Later", fontWeight: 500, fontSize: 12, color: AppColors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Column(
                      children: List.generate(languageList.length, (index) {
                        final entry = languageList[index];
                        entry.language = "Hindi";
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            app_dropdown_button(
                              header: "Language *",
                              options: ["Hindi", "English", "Punjabi", "Bengali", "Other"],
                              value: entry.language,
                              onChanged: (selected) => setState(() => entry.language = selected),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Checkbox(
                                  value: entry.canRead,
                                  onChanged: (val) => setState(() => entry.canRead = val ?? false),
                                ),
                                AppText("Read", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                                const SizedBox(width: 20),
                                Checkbox(
                                  value: entry.canWrite,
                                  onChanged: (val) => setState(() => entry.canWrite = val ?? false),
                                ),
                                AppText("Write", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                                const SizedBox(width: 20),
                                Checkbox(
                                  value: entry.canSpeak,
                                  onChanged: (val) => setState(() => entry.canSpeak = val ?? false),
                                ),
                                AppText("Speak", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                              ],
                            ),
                            const SizedBox(height: 10),
                          ],
                        );
                      }),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          languageList.add(LanguageEntry());
                        });
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.add, color: AppColors.red),
                          SizedBox(width: 6),
                          AppText("+ ADD NEW LANGUAGE", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.red),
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
                    onPressed: () => context..push('/job_profile/7/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/9/Security%20Guard') : null,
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

class LanguageEntry {
  String language = "";
  bool canRead = false;
  bool canWrite = false;
  bool canSpeak = false;
}*/

class job_profile_languages extends StatefulWidget {
  const job_profile_languages({super.key});

  @override
  State<job_profile_languages> createState() => _JobProfileLanguageState();
}

class _JobProfileLanguageState extends State<job_profile_languages> {
  List<LanguageEntry> languageList = [];
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    final firstEntry = LanguageEntry();
    languageList.add(firstEntry);
    checkMandatoryFields(); // ✅ Validate initial state
  }

  void checkMandatoryFields() {
    final first = languageList.first;
    final filled = first.language.isNotEmpty;
    setState(() {
      isNextEnabled = filled;
    });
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
                        AppText("Language", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                        GestureDetector(
                          onTap: () => context.push('/job_profile/10/Security%20Guard'),
                          child: AppText("Skip for Later", fontWeight: 500, fontSize: 12, color: AppColors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Column(
                      children: List.generate(languageList.length, (index) {
                        final entry = languageList[index];
                        entry.language = "Please select";

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            app_dropdown_button(
                              header: "Language *",
                              options: ["Please select", "Hindi", "English", "Punjabi", "Bengali", "Other"],
                              value: entry.language,
                              onChanged: (selected) => setState(() { entry.language = selected; checkMandatoryFields(); }),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Checkbox(
                                  value: entry.canRead,
                                  onChanged: (val) => setState(() => entry.canRead = val ?? false),
                                ),
                                AppText("Read", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                                const SizedBox(width: 20),
                                Checkbox(
                                  value: entry.canWrite,
                                  onChanged: (val) => setState(() => entry.canWrite = val ?? false),
                                ),
                                AppText("Write", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                                const SizedBox(width: 20),
                                Checkbox(
                                  value: entry.canSpeak,
                                  onChanged: (val) => setState(() => entry.canSpeak = val ?? false),
                                ),
                                AppText("Speak", fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                              ],
                            ),
                            const SizedBox(height: 10),
                          ],
                        );
                      }),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          languageList.add(LanguageEntry());
                          checkMandatoryFields(); // ✅ Validate after adding
                        });
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.add, color: AppColors.red),
                          SizedBox(width: 6),
                          AppText("+ ADD NEW LANGUAGE", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.red),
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
                    onPressed: () => context.push('/job_profile/7/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/9/Security%20Guard') : null,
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

class LanguageEntry {
  String language = "";
  bool canRead = false;
  bool canWrite = false;
  bool canSpeak = false;
}

