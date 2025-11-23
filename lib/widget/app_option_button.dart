import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

class SelectableButtonGroup extends StatefulWidget {
  final List<String> options;
  final String? initialValue;
  final ValueChanged<String> onSelected;

  const SelectableButtonGroup({
    super.key,
    required this.options,
    required this.onSelected,
    this.initialValue,
  });

  @override
  State<SelectableButtonGroup> createState() => _SelectableButtonGroupState();
}

class _SelectableButtonGroupState extends State<SelectableButtonGroup> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue ?? widget.options.first;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: widget.options.map((label) {
        final bool isSelected = label == selectedValue;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() => selectedValue = label);
              widget.onSelected(label);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.optionbuttonred : AppColors.white,
                border: Border.all(color: isSelected ? AppColors.optionbuttonred : AppColors.subhead),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? AppColors.optionbuttonred : AppColors.subhead,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}


class SelectableButtonGroup1 extends StatefulWidget {
  final List<String> options;
  final String? initialValue;
  final ValueChanged<String> onSelected;

  const SelectableButtonGroup1({
    super.key,
    required this.options,
    required this.onSelected,
    this.initialValue,
  });

  @override
  State<SelectableButtonGroup1> createState() => _SelectableButtonGroupState1();
}

class _SelectableButtonGroupState1 extends State<SelectableButtonGroup1> {
  late String selectedValue;
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue ?? widget.options.first;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String get enteredText => _textController.text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Selectable buttons
        Row(
          children: widget.options.map((label) {
            final bool isSelected = label == selectedValue;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() => selectedValue = label);
                  widget.onSelected(label);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.optionbuttonred : AppColors.white,
                    border: Border.all(color: isSelected ? AppColors.red : AppColors.subhead),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isSelected ? AppColors.red : AppColors.subhead,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 16),

        // Text input field
        TextField(
          controller: _textController,
          decoration: const InputDecoration(
            labelText: "Enter your value",
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}