import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';


class AppTextInput extends StatelessWidget {
  final String label;
  final String hint;
  final bool isMandatory;
  final bool isEnabled;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const AppTextInput({
    super.key,
    required this.label,
    required this.hint,
    this.isMandatory = false,
    this.isEnabled = true,
    this.suffixIcon,
    this.controller,
    this.keyboardType = TextInputType.text,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          isMandatory ? "$label *" : label,
          fontWeight: 500,
          fontSize: 14,
          lineHeightPx: 18,
          lineHeightPercent: 125,
          color: AppColors.subhead,
        ),
        const SizedBox(height: 4),
        Container(
          height: 47,
          width: 320,
          child: TextField(
            controller: controller,
            enabled: isEnabled,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              border: const OutlineInputBorder(),
              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}


class AppTextInput2 extends StatelessWidget {
  final String label;
  final String hint;
  final bool isMandatory;
  final bool isEnabled;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const AppTextInput2({
    super.key,
    required this.label,
    required this.hint,
    this.isMandatory = false,
    this.isEnabled = true,
    this.suffixIcon,
    this.controller,
    this.keyboardType = TextInputType.text,

  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController _textController = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          isMandatory ? "$label *" : label,
          fontWeight: 600,
          fontSize: 14,
          lineHeightPx: 18,
          color: AppColors.subhead,
        ),
        const SizedBox(height: 4),
        Container(
          height: 47,
          child: TextField(
            controller: controller,
            enabled: isEnabled,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              border: const OutlineInputBorder(),
              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}

class AppTextInput200 extends StatelessWidget {
  final String label;
  final String hint;
  final int txtwidth;
  final bool isMandatory;
  final bool isEnabled;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const AppTextInput200({
    super.key,
    required this.label,
    required this.hint,
    this.txtwidth = 320,
    this.isMandatory = false,
    this.isEnabled = true,
    this.suffixIcon,
    this.controller,
    this.keyboardType = TextInputType.text,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          isMandatory ? "$label *" : label,
          fontWeight: 600,
          fontSize: 14,
          lineHeightPx: 18,
          color: AppColors.subhead,
        ),
        const SizedBox(height: 4),
        Container(
          height: 47,
          width: txtwidth < 320? txtwidth.toDouble(): 320,
          child: TextField(
            controller: controller,
            enabled: isEnabled,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              border: const OutlineInputBorder(),
              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}

