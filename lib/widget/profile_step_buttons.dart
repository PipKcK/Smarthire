import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

class ProfileStepButtons extends StatelessWidget {
  final int activeIndex;

  const ProfileStepButtons({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> labels = ['Upload Aadhar', 'Personal Details', 'Other Details'];

    return Container(
      height: 56,
      width: 360,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(3, (index) {
          final bool isActive = index == activeIndex;
          final bool isCompleted = index < activeIndex;

          Color borderColor;
          Color textColor;
          Color? backgroundColor;

          if (isCompleted) {
            borderColor = AppColors.activeGreenBorder;
            textColor = Colors.white;
            backgroundColor = AppColors.activeGreenBorder;
          } else if (isActive) {
            borderColor = AppColors.activeGreenBorder;
            textColor = AppColors.activeGreenText;
            backgroundColor = null;
          } else {
            borderColor = AppColors.inactiveWhiteBorder;
            textColor = AppColors.inactiveWhiteText;
            backgroundColor = null;
          }

          return Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: isActive ? 4 : 6),
            decoration: ShapeDecoration(
              color: backgroundColor,
              shape: StadiumBorder(
                side: BorderSide(color: borderColor),
              ),
            ),
            alignment: Alignment.center,
            child: AppText(
              labels[index],
              color: textColor,
              fontWeight: isActive || isCompleted ? 600 : 400,
              fontSize: isActive || isCompleted ? 12 : 11,
              lineHeightPercent: 125,
            ),
          );
        }),
      ),
    );
  }
}