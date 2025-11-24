import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/view/6_camera_upload.dart';

class UploadAdhaarScreen extends StatelessWidget {
  const UploadAdhaarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.white,
            title: AppText(
              "Create Profile",
              fontWeight: 700,
              fontSize: 20,
              lineHeightPercent: 125,
              color: AppColors.headline,
            )
        ),
      body: SafeArea(
        child: Center(
            child: Column(
              children: [
                // C1
                Container(
                    //color: AppColors.debugColor.withOpacity(0.3),
                    height: 56,
                    width: 360,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                    child: Container(
                      //color: AppColors.debugColor.withOpacity(0.3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: ShapeDecoration(
                              shape: StadiumBorder(
                                side: BorderSide(color: AppColors.activeGreenBorder),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: AppText(
                              'Upload Aadhar',
                              color: AppColors.activeGreenText,
                              fontWeight: 600,
                              fontSize: 12,
                              lineHeightPercent: 125,
                            ),
                          ),
                          //SizedBox(width: 10,),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: ShapeDecoration(
                              shape: StadiumBorder(
                                side: BorderSide(color: AppColors.inactiveWhiteBorder),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: AppText(
                              'Personal Details',
                              color: AppColors.inactiveWhiteText,
                              fontWeight: 400,
                              fontSize: 11,
                              lineHeightPercent: 125,
                            ),
                          ),
                          //SizedBox(width: 10,),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: ShapeDecoration(
                              shape: StadiumBorder(
                                side: BorderSide(color: AppColors.inactiveWhiteBorder),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: AppText(
                              'Other Details',
                              color: AppColors.inactiveWhiteText,
                              fontWeight: 400,
                              fontSize: 11,
                              lineHeightPercent: 125,
                            ),
                          ),
                        ],
                      )

                    )
                ),
                // C2
                Container(

                  height: 562,
                  width: 360,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    children: [
                      SizedBox(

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
                                'assets/logo/digilocker.svg',
                                fit: BoxFit.contain,
                              )
                            ),
                            Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const CameraUpload(uploadorscan: true,)),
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
/*                            Material(
                              color: Colors.transparent, // keeps your custom Container styling
                              child: InkWell(
                                borderRadius: BorderRadius.circular(8), // match Container radius
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const CameraUpload(uploadorscan: true,)),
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
                                    MaterialPageRoute(builder: (context) => const CameraUpload(uploadorscan: false,)),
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
                            ),*/

                            UploadButton(
                              assetPath: 'assets/illustration/upload.svg',
                              onPressed: () => context.push('/upload-adhaar/true'),
                            ),
                            UploadButton(
                              assetPath: 'assets/illustration/scan.svg',
                              onPressed: () => context.push('/scan-adhaar'),
                            ),

                          ],
                        )
                      ),
                    ],
                  )
                )
              ],
            )
        ),
      ),
    );
  }
}
