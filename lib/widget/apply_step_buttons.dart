import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

/*class apply_step_buttons extends StatelessWidget {
  final int activeIndex;

  const apply_step_buttons({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> labels = ['Personal', 'Education', 'Documents','Address', 'Experience', 'Physical','Family', 'Bank', 'Languages', 'Appointment', 'Payment'];

    return Container(
      height: 56,
      width: 360,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(11, (index) {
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
}*/

/*
class apply_step_buttons extends StatelessWidget {
  final int activeIndex;

  const apply_step_buttons({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
      'Personal', 'Education', 'Documents', 'Address', 'Experience',
      'Physical', 'Family', 'Bank', 'Languages', 'Appointment', 'Payment'
    ];
    int ndx1 = activeIndex;
    return Container(
      height: 56,
      width: 360,

      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: List.generate(4, (ndx) {
          final bool isCompleted = ndx < activeIndex;
          final bool isActive = ndx == activeIndex;
          final bool isFuture = ndx > activeIndex;

          print('Index: $ndx, Completed: $isCompleted, Active: $isActive, Future: $isFuture');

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
              shape: StadiumBorder(side: BorderSide(color: borderColor),),
            ),
            alignment: Alignment.center,

            child: AppText(
              labels[ndx],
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
*/
class apply_step_buttons extends StatelessWidget {
  final int activeIndex;

  const apply_step_buttons({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
      'Personal', 'Education', 'Documents', 'Address', 'Experience',
      'Physical', 'Family', 'Bank', 'Languages', 'Appointment', 'Payment'
    ];

    // Clamp start and end to stay within bounds
    int startIndex = activeIndex - 1;
    if (activeIndex == 0) {
      startIndex = 0;
    } else if (activeIndex >= labels.length - 3) {
      startIndex = labels.length - 4;
    }

    final int endIndex = (startIndex + 4).clamp(0, labels.length);
    final List<String> visibleLabels = labels.sublist(startIndex, endIndex);

    return Container(
      height: 56,
      width: 360,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(visibleLabels.length, (ndx) {
          final int actualIndex = startIndex + ndx;
          final bool isActive = actualIndex == activeIndex;
          final bool isCompleted = actualIndex < activeIndex;
          final bool isFuture = actualIndex > activeIndex;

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
              shape: StadiumBorder(side: BorderSide(color: borderColor)),
            ),
            alignment: Alignment.center,
            child: AppText(
              visibleLabels[ndx],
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