import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_datepicker.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_option_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/view/13_job_profile.dart';

/*
class job_profile_documents extends StatefulWidget {
  const job_profile_documents({super.key});
  @override
  State<job_profile_documents> createState() => _JobProfileDocumentsState();
}

class _JobProfileDocumentsState extends State<job_profile_documents> {
  String selectedProofPurpose = "";
  bool isNextEnabled = false;

  final List<String> documentOptions = [
    "Driver's license",
    "Bank Passbook",
    "Electricity Bill",
    "Birth Certificate",
    "Passport",
    "Others",
  ];

  @override
  void initState() {
    super.initState();
    checkMandatoryFields();
  }

  void checkMandatoryFields() {
    setState(() {
      isNextEnabled = selectedProofPurpose.isNotEmpty;
    });
  }

  void onProofPurposeSelected(String value) {
    selectedProofPurpose = value;
    checkMandatoryFields();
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
                      AppText("Documents", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                      const SizedBox(height: 4),
                      AppText("* Mandatory fields", fontWeight: 700, fontSize: 12, lineHeightPx: 16, color: AppColors.red),
                      const SizedBox(height: 8),

                      AppText("Please select the purpose for which you are uploading the selected document.",
                          fontWeight: 500, fontSize: 14, lineHeightPx: 18, color: AppColors.subhead),
                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          AppText("Aadhar Card", fontWeight: 600, fontSize: 16, lineHeightPx: 20, color: Colors.black),
                          Icon(Icons.check_circle, color: Colors.green),
                        ],
                      ),
                      const SizedBox(height: 4),

                      AppText("Select proof used for?", fontWeight: 600, fontSize: 14, lineHeightPx: 18, color: AppColors.red),
                      const SizedBox(height: 4),

                      app_dropdown_button(
                        header: "Proof Purpose *",
                        options: ["Identity Verification", "Address Proof", "Date of Birth Proof"],
                        value: selectedProofPurpose,
                        onChanged: (selected) => onProofPurposeSelected(selected),
                      ),
                      const SizedBox(height: 12),

                      AppText("Upload Additional Documents", fontWeight: 600, fontSize: 16, lineHeightPx: 20, color: AppColors.subhead),
                      const SizedBox(height: 6),

                      Column(
                        children: documentOptions.map((doc) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              children: [
                                const Icon(Icons.upload_file, color: Colors.black),
                                const SizedBox(width: 10),
                                AppText(doc, fontWeight: 500, fontSize: 14, lineHeightPx: 18, color: Colors.black),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Button
            Container(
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
                onPressed: isNextEnabled? () => context.push('/job_profile/3/Security%20Guard') : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/

class job_profile_documents extends StatefulWidget {
  const job_profile_documents({super.key});
  @override
  State<job_profile_documents> createState() => _JobProfileDocumentsState();
}

class _JobProfileDocumentsState extends State<job_profile_documents> {
  List<DocumentEntry> documents = [
    DocumentEntry(name: "Aadhar Card"),
    DocumentEntry(name: "Driver's License"),
    DocumentEntry(name: "Bank Passbook"),
    DocumentEntry(name: "Electricity Bill"),
    DocumentEntry(name: "Birth Certificate"),
    DocumentEntry(name: "Passport"),
    DocumentEntry(name: "Others"),
  ];

  void showProofSelector(DocumentEntry entry) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText("${entry.name} proof use for", fontWeight: 600, fontSize: 16, lineHeightPx: 20, color: AppColors.subhead),
                const SizedBox(height: 12),
                ...entry.purposes.map((purpose) {
                  return CheckboxListTile(
                    title: AppText(purpose.label, fontSize: 14, fontWeight: 500, color: AppColors.subhead),
                    value: purpose.selected,
                    onChanged: (val) {
                      setModalState(() => purpose.selected = val ?? false);
                    },
                  );
                }).toList(),
                const SizedBox(height: 10),
                Center(
                  child: AppButton(
                    text: "Done",
                    height: 36,
                    width: 120,
                    onPressed: () {
                      setState(() {
                        entry.hasSelectedPurpose = entry.purposes.any((p) => p.selected);
                      });
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  void handleUpload(DocumentEntry entry) {
    // Placeholder for upload logic
    print("Uploading ${entry.name}");
    // You can later use: entry.name, entry.purposes.where((p) => p.selected).map((p) => p.label)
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
                    AppText("Documents", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                    const SizedBox(height: 4),
                    AppText("Please select the purpose for which you are uploading the selected document.",
                        fontWeight: 500, fontSize: 12, lineHeightPx: 16, color: AppColors.subhead),
                    const SizedBox(height: 12),
                    Column(
                      children: documents.map((entry) {
                        return GestureDetector(
                          onTap: () => showProofSelector(entry),
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.inactiveWhiteBorder),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                UploadButton(
                                  onPressed: () => context.push('/upload-adhaar'),

                                ),

                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [

                                          AppText(entry.name, fontWeight: 600, fontSize: 14, color: AppColors.subhead),
                                          const SizedBox(width: 8),
                                          if (entry.hasSelectedPurpose)
                                            const Icon(Icons.check_circle, color: Colors.green, size: 18),
                                        ],
                                      ),
                                      if (entry.hasSelectedPurpose)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 4),
                                          child: AppText(
                                            entry.selectedPurposes.join(", "),
                                            fontSize: 12,
                                            fontWeight: 500,
                                            color: AppColors.activeGreenText,
                                          ),
                                        ),
                                      if (!entry.hasSelectedPurpose)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 4),
                                          child: AppText(
                                            "Select proof used for?",
                                            fontSize: 12,
                                            fontWeight: 500,
                                            color: AppColors.red,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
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
                onPressed: () => context.push('/job_profile/3/Security%20Guard'),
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
                    onPressed: () => context.push('/job_profile/3/Security%20Guard') ,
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

class DocumentEntry {
  final String name;
  bool hasSelectedPurpose = false;
  List<DocumentPurpose> purposes = [
    DocumentPurpose(label: "Official ID proof"),
    DocumentPurpose(label: "Address Verification"),
    DocumentPurpose(label: "Age Verification"),
  ];

  DocumentEntry({required this.name});

  List<String> get selectedPurposes =>
      purposes.where((p) => p.selected).map((p) => p.label).toList();
}

class DocumentPurpose {
  final String label;
  bool selected;

  DocumentPurpose({required this.label, this.selected = false});
}