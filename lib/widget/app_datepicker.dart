import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

Widget AppDatePicker({
  required String label,
  required TextEditingController controller,
  String hint = "DD/MM/YYYY",
  bool isMandatory = false,
}) {
  return Builder(
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "$label${isMandatory ? " *" : ""}",
          fontWeight: 600,
          fontSize: 14,
          lineHeightPx: 18,
          color: AppColors.subhead,
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime(1990),
              firstDate: DateTime(1950),
              lastDate: DateTime(DateTime.now().year + 1),
            );
            if (picked != null) {
              controller.text = "${picked.day.toString().padLeft(2, '0')}/"
                  "${picked.month.toString().padLeft(2, '0')}/"
                  "${picked.year}";
            }
          },
          child: AbsorbPointer(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hint,
                suffixIcon: const Icon(Icons.calendar_today),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
