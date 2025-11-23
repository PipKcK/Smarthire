import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/profile_step_buttons.dart';
import 'package:smarthire/view/6_camera_upload.dart';
import 'package:smarthire/view/8_create_profile_personal.dart';
import 'package:smarthire/view/9_create_profile_other.dart';

// Main screen
class UploadAdhaarScreen1 extends StatelessWidget {
  final int activeIndex;


  UploadAdhaarScreen1({super.key, required this.activeIndex});

  Widget getContentForTab(int index, BuildContext context) {
    switch (index) {
      case 0:
        return Container(
          //color: AppColors.red.withOpacity(0.3),
            height: 562,
            width: 360,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                SizedBox(
                  //color: AppColors.red.withOpacity(0.3),
                  height: 50,
                  width: 320,
                  child: AppText(
                    "Upload your Aadhar card for\nverification purpose",
                    fontSize: 20,
                    fontWeight: 600,
                    lineHeightPercent: 100,
                    letterSpacingPercent: 0.5,
                  ),
                ),
                SizedBox(height: 24),
                Container(
                    height: 112.45,
                    width: 320,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.chipBorder, width: 1),
                      borderRadius: BorderRadius.circular(8),
                      //color: AppColors.debugColor.withOpacity(0.3),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                            width: 121.44,
                            height: 24.45,
                            //color: AppColors.debugColor.withOpacity(0.3),
                            child: SvgPicture.asset(
                              'assets/illustration/Digilocker.svg',
                              fit: BoxFit.contain,
                            )
                        ),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const CameraUpload(uploadorscan: true)),
                              );

                            },
                            child: SizedBox(
                              width: 288,
                              height: 32,
                              child: Center(
                                child: AppText(
                                  "Securely upload your official copies of your government documents from DigiLocker",
                                  fontWeight: 400,
                                  fontSize: 14,
                                  lineHeightPercent: 113,
                                  textAlign: TextAlign.center,
                                  color: AppColors.inpFieldConst,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    )
                ),
                SizedBox(
                  //color: AppColors.activeGreenText.withOpacity(0.3),
                    height: 112.45,
                    width: 320,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Material(
                          color: Colors.transparent, // keeps your custom Container styling
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8), // match Container radius
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const CameraUpload(uploadorscan: true)),
                              );
                            },
                            child: Container(
                              height: 100,
                              width: 154,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 19),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.chipBorder, width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: SvgPicture.asset(
                                'assets/illustration/upload.svg',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8), // match the Container’s radius
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const CameraUpload(uploadorscan: false)),
                              );
                            },
                            child: Container(
                              height: 100,
                              width: 154,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 19),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.chipBorder, width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: SvgPicture.asset(
                                'assets/illustration/scan.svg',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                ),
              ],
            )
        );//const Text("Upload Aadhar Section");
      case 1:
        return create_profile_personal();
      case 2:
        return CreateProfileOther();
      case 3:
        return const Text("Other Details Section");
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    final adh = MediaQuery.of(context).size.height - 168;
    //final int ndx = activeIndex > 0 ? activeIndex-1: activeIndex;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: AppText(
          "Create Profile",
          fontWeight: 700,
          fontSize: 20,
          lineHeightPercent: 125,
          color: AppColors.headline,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            ProfileStepButtons(activeIndex: activeIndex),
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