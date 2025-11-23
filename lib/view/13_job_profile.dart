import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/view/15_job_profile_education.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/apply_step_buttons.dart';
import 'package:smarthire/view/6_camera_upload.dart';
import 'package:smarthire/view/14_job_profile_personal.dart';
import 'package:smarthire/view/16_job_profile_documents.dart';
import 'package:smarthire/view/17_job_profile_address.dart';
import 'package:smarthire/view/18_job_profile_experience.dart';
import 'package:smarthire/view/19_job_profile_physical.dart';
import 'package:smarthire/view/20_job_profile_family.dart';
import 'package:smarthire/view/21_job_profile_bank.dart';
import 'package:smarthire/view/22_job_profile_languages.dart';
import 'package:smarthire/view/23_job_profile_appointment.dart';
import 'package:smarthire/view/24_job_profile_payment.dart';

// Main screen
class job_profile extends StatelessWidget {
  final int activeIndex;
  final String jobtitle;


  job_profile({super.key, required this.activeIndex, required this.jobtitle});

  Widget getContentForTab(int index, BuildContext context) {
    switch (index) {
      case 0:
        return job_profile_personal();
      case 1:
        return job_profile_education();
      case 2:
        return job_profile_documents();
      case 3:
        return job_profile_address();
      case 4:
        return job_profile_experience();
      case 5:
        return job_profile_physical();
      case 6:
        return job_profile_family();
      case 7:
        return job_profile_bank();
      case 8:
        return job_profile_languages();
      case 9:
        return job_profile_appointment();
      case 10:
        return job_profile_payment();
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    final adh = MediaQuery.of(context).size.height - 168;
    final int ndx = activeIndex > 0 ? activeIndex-1: activeIndex;

    return Scaffold(
      //backgroundColor: AppColors.debugColor.withOpacity(0.3),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: AppText(
          jobtitle,
          fontWeight: 700,
          fontSize: 20,
          lineHeightPercent: 125,
          color: AppColors.headline,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            apply_step_buttons(activeIndex: activeIndex),
            Expanded(
              child: Center(
                child: getContentForTab(activeIndex, context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}