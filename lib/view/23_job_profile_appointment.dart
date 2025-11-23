
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/widget/app_datepicker.dart';

class job_profile_appointment extends StatefulWidget {
  const job_profile_appointment({super.key});

  @override
  State<job_profile_appointment> createState() => _JobProfileAppointmentState();
}

class _JobProfileAppointmentState extends State<job_profile_appointment> {
  String selectedState = "New Delhi";
  String selectedCity = "";
  String selectedTimeSlot = "";
  TextEditingController dateController = TextEditingController();

  final Map<String, List<String>> stateCityMap = {
    "Uttar Pradesh": ["Lucknow", "Noida", "Ghaziabad"],
    "New Delhi": ["New Delhi"],
  };

  final Map<String, List<String>> officeMap = {
    "New Delhi": [
      "SIS Okhla, A-286, 2nd Floor, Okhla Phase I, New Delhi, Delhi 110020",
      "SIS Okhla, A-286, 2nd Floor, Okhla Phase I, New Delhi, Delhi 110020",
      "SIS Okhla, A-286, 2nd Floor, Okhla Phase I, New Delhi, Delhi 110020",
    ],
    "Lucknow": [
      "SIS Lucknow, 1st Floor, Gomti Nagar, Lucknow, UP 226010",
    ],
    "Noida": [
      "SIS Noida, Sector 62, Noida, UP 201301",
    ],
    "Ghaziabad": [
      "SIS Ghaziabad, Raj Nagar, Ghaziabad, UP 201002",
    ],
  };

  final List<String> timeSlots = [
    "10:00 AM",
    "11:00 AM",
    "12:00 PM",
    "02:00 PM",
    "03:00 PM",
  ];

  bool get isNextEnabled =>
      selectedState.isNotEmpty &&
          selectedCity.isNotEmpty &&
          dateController.text.isNotEmpty &&
          selectedTimeSlot.isNotEmpty;

  @override
  void dispose() {
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> cities = selectedState.isNotEmpty ? stateCityMap[selectedState]! : [];

    final List<String> offices = selectedCity.isNotEmpty ? officeMap[selectedCity] ?? [] : [];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                /*child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText("Schedule Appointment", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                    const SizedBox(height: 8),

                    app_dropdown_button(
                      header: "State *",
                      options: stateCityMap.keys.toList(),
                      value: selectedState,
                      onChanged: (val) => setState(() {selectedState = val; selectedCity = ""; }),
                    ),
                    const SizedBox(height: 6),
                    if (cities.isNotEmpty)
                      app_dropdown_button(
                        header: "City *",
                        options: cities,
                        value: cities.first,
                        onChanged: (val) => setState(() {selectedCity = val;}),
                      ),
                    const SizedBox(height: 6),
                    AppDatePicker(label: "Select Date *", hint: "Select Date *", controller: dateController),
                    const SizedBox(height: 6),
                    AppText("Select Time Slot *", fontWeight: 600, fontSize: 14, color: AppColors.subhead),
                    Wrap(
                      spacing: 10,
                      children: timeSlots.map((slot) {
                        final isSelected = slot == selectedTimeSlot;
                        return ChoiceChip(
                          label: Text(slot),
                          selected: isSelected,
                          onSelected: (_) => setState(() => selectedTimeSlot = slot),
                          selectedColor: AppColors.red,
                          labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.subhead),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                    if (offices.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Available Offices", fontWeight: 600, fontSize: 14, color: AppColors.subhead),
                          const SizedBox(height: 6),
                          ...offices.map((office) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: AppText(office, fontSize: 12, color: AppColors.subhead),
                          )),
                        ],
                      ),
                  ],
                ),*/
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText("Schedule Appointment", fontWeight: 600, fontSize: 20, lineHeightPx: 25, color: AppColors.subhead),
                    const SizedBox(height: 8),

                    // 1. State Dropdown
                    app_dropdown_button(
                      header: "State *",
                      options: stateCityMap.keys.toList(),
                      value: selectedState,
                      onChanged: (val) => setState(() {
                        selectedState = val;
                        selectedCity = "";
                      }),
                    ),
                    const SizedBox(height: 6),

                    // 2. City Dropdown
                    if (cities.isNotEmpty)
                      app_dropdown_button(
                        header: "City *",
                        options: cities,
                        value: selectedCity.isNotEmpty ? selectedCity : cities.first,
                        onChanged: (val) => setState(() {
                          selectedCity = val;
                        }),
                      ),
                    const SizedBox(height: 6),

                    // 3. Office Dropdown
                    if (offices.isNotEmpty)
                      app_dropdown_button(
                        header: "Office *",
                        options: offices,
                        value: offices.first,
                        onChanged: (val) {
                          // Optional: store selected office if needed
                        },
                      ),
                    const SizedBox(height: 6),

                    // 4. Date Picker
                    AppDatePicker(label: "Select Date *", hint: "Select Date *", controller: dateController),
                    const SizedBox(height: 6),

                    // 5. Time Slot
                    AppText("Select Time Slot *", fontWeight: 600, fontSize: 14, color: AppColors.subhead),
                    Wrap(
                      spacing: 10,
                      children: timeSlots.map((slot) {
                        final isSelected = slot == selectedTimeSlot;
                        return ChoiceChip(
                          label: Text(slot),
                          selected: isSelected,
                          onSelected: (_) => setState(() => selectedTimeSlot = slot),
                          selectedColor: AppColors.red,
                          labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.subhead),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),

              ),
            ),
            Container(
              color: AppColors.red.withOpacity(0.3),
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
                    onPressed: () => context.push('/job_profile/8/Security%20Guard'),
                  ),
                  AppButton(
                    text: "Next",
                    height: 24,
                    width: 140,
                    paddingLR: 0,
                    paddingTB: 0,
                    onPressed: isNextEnabled ? () => context.push('/job_profile/10/Security%20Guard') : null,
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