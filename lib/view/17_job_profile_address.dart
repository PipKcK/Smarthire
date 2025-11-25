import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text_input.dart';

class job_profile_address extends StatefulWidget {
  const job_profile_address({super.key});

  @override
  State<job_profile_address> createState() => _JobProfileAddressState();
}

class _JobProfileAddressState extends State<job_profile_address> {
  final AddressEntry presentAddress = AddressEntry();
  final AddressEntry permanentAddress = AddressEntry();

  bool sameAsAadhar = false;
  bool sameAsPresent = false;
  bool isNextEnabled = false;

  @override
  void initState() {
    super.initState();
    addListeners(presentAddress);
    addListeners(permanentAddress);
  }

  void addListeners(AddressEntry entry) {
    entry.pinController.addListener(checkMandatoryFields);
    entry.districtController.addListener(checkMandatoryFields);
    entry.stateController.addListener(checkMandatoryFields);
    entry.cityController.addListener(checkMandatoryFields);
    entry.addressController.addListener(checkMandatoryFields);
  }

  void checkMandatoryFields() {
    final bool presentFilled = presentAddress.isFilled;
    final bool permanentFilled = permanentAddress.isFilled;

    setState(() {
      isNextEnabled = presentFilled && permanentFilled;
    });
  }

  void copyPresentToPermanent() {
    permanentAddress.pinController.text = presentAddress.pinController.text;
    permanentAddress.districtController.text = presentAddress.districtController.text;
    permanentAddress.stateController.text = presentAddress.stateController.text;
    permanentAddress.cityController.text = presentAddress.cityController.text;
    permanentAddress.addressController.text = presentAddress.addressController.text;
  }

  @override
  void dispose() {
    presentAddress.dispose();
    permanentAddress.dispose();
    super.dispose();
  }

  Widget addressSection(String title, AddressEntry entry, {bool showCheckbox = false, bool isPresent = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText(title, fontWeight: 600, fontSize: 16, lineHeightPx: 20, color: AppColors.subhead),
            if (showCheckbox)
              Checkbox(
                value: isPresent ? sameAsAadhar : sameAsPresent,
                onChanged: (value) {
                  setState(() {
                    if (isPresent) {
                      sameAsAadhar = value ?? false;
                      // Add autofill logic if needed
                    } else {
                      sameAsPresent = value ?? false;
                      if (sameAsPresent) copyPresentToPermanent();
                    }
                  });
                },
              ),
            if (showCheckbox)
              AppText(isPresent ? "Same as Aadhar" : "Same as Present Address",
                  fontWeight: 500, fontSize: 12, lineHeightPx: 16, color: AppColors.subhead),
          ],
        ),
        const SizedBox(height: 6),
        AppTextInput(label: "PIN Code *", hint: "PIN Code *",controller: entry.pinController),
        const SizedBox(height: 6),
        AppTextInput(label: "District *", hint: "District *", controller: entry.districtController),
        const SizedBox(height: 6),
        AppTextInput(label: "State *", hint: "State *", controller: entry.stateController),
        const SizedBox(height: 6),
        AppTextInput(label: "City *", hint: "City *", controller: entry.cityController),
        const SizedBox(height: 6),
        AppTextInput(label: "Address *", hint: "Address *", controller: entry.addressController),
        const SizedBox(height: 10),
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
                    AppText("Address Details", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                    const SizedBox(height: 4),
                    AppText("* Mandatory fields", fontWeight: 700, fontSize: 12, lineHeightPx: 16, color: AppColors.red),
                    const SizedBox(height: 8),
                    addressSection("PRESENT ADDRESS", presentAddress, showCheckbox: true, isPresent: true),
                    addressSection("PERMANENT ADDRESS", permanentAddress, showCheckbox: true),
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
                onPressed: isNextEnabled ? () => context.push('/job_profile/4/Security%20Guard') : null,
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
                    onPressed: () => context.push('/job_profile/2/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/4/Security%20Guard') : null,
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

class AddressEntry {
  final TextEditingController pinController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  bool get isFilled =>
      pinController.text.isNotEmpty &&
          districtController.text.isNotEmpty &&
          stateController.text.isNotEmpty &&
          cityController.text.isNotEmpty &&
          addressController.text.isNotEmpty;

  void dispose() {
    pinController.dispose();
    districtController.dispose();
    stateController.dispose();
    cityController.dispose();
    addressController.dispose();
  }
}