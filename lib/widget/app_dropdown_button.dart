import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

class app_dropdown_button extends StatelessWidget {
  final String header;
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;

  const app_dropdown_button({
    super.key,
    required this.header,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$header *", style: const TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: value,
          items: options.map((item) {
            return DropdownMenuItem(value: item, child: Text(item) );
          }).toList(),
          onChanged: (selected) {
            if (selected != null) {
              onChanged(selected); // Return selected value
            }
          },
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
      ],
    );
  }
}