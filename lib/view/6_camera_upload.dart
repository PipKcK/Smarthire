import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/language_chip.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/upload_box.dart';
import 'package:smarthire/widget/step_tags.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:smarthire/view/5_upload_adhaar_screen.dart';
import 'package:smarthire/view/7_create_profile.dart';

class CameraUpload extends StatefulWidget {
  final bool uploadorscan;


  const CameraUpload({super.key, required this.uploadorscan});

  @override
  State<CameraUpload> createState() => _CameraUploadState();
}

class _CameraUploadState extends State<CameraUpload> {
  String? frontImagePath;
  String? backImagePath;
  bool get isSubmitEnabled => frontImagePath != null && backImagePath != null;

  @override
  Widget build(BuildContext context) {
    final adh = MediaQuery.of(context).size.height - 198;
    final String task = widget.uploadorscan ? "Upload": "Scan";

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          title: AppText(
            task,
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
                    color: AppColors.red.withOpacity(0.3),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    height: adh,
                    width: 360,
                    child: Column(
                        children:[
                          Expanded(child: Container()),
                          UploadBox(
                            label: "assets/illustration/upload_icon.svg",
                            label1: "$task Front Cover",
                            label2: "Aadhar Front Cover",
                            useImagePicker: widget.uploadorscan,
                            onImageSelected: (path) {
                              setState(() {
                                frontImagePath = path;
                              });
                            },


                          ),
                          UploadBox(
                            label: "assets/illustration/upload_icon.svg",
                            label1: "$task Back Cover",
                            label2: "Aadhar Back Cover",
                            useImagePicker: widget.uploadorscan,
                            onImageSelected: (path) { setState(() {backImagePath = path; }); },
                          ),
                        ]
                    )
                ),
                // C2
                Container(
                  //color: AppColors.debugColor.withOpacity(0.3),
                    height: 64,
                    width: 360,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: AppButton(
                      text: "Submit",
                      height: 24,
                      width: 320,
                      paddingLR: 0,
                      paddingTB: 0,
                      backgroundColor: AppColors.red, // active state color
                      onPressed: isSubmitEnabled
                          ? () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => UploadAdhaarScreen1(activeIndex: 1),
                          ),
                        );
                      }
                          : null, // when null, button is disabled and uses gray colors
                    )
                )
              ],
            )
        ),
      ),
    );
  }
}

