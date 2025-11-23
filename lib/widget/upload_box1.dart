import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:image_picker/image_picker.dart';
import 'package:doc_scan_flutter/doc_scan.dart';

class UploadBox1 extends StatefulWidget {
  final String label;
  final String label1;
  final String label2;
  final ValueChanged<String?> onImageSelected; // NEW

  const UploadBox1({
    super.key,
    required this.label,
    required this.label1,
    required this.label2,
    required this.onImageSelected,
  });

  @override
  State<UploadBox1> createState() => _UploadBoxState();
}

class _UploadBoxState extends State<UploadBox1> {
  String? imagePath;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => imagePath = image.path);
      widget.onImageSelected(image.path); // Notify parent
    }
  }

  Future<void> scanDocument() async {
    try {
      final List<String>? scannedImages = await DocumentScanner.scan();

      if (scannedImages != null && scannedImages.isNotEmpty) {
        final String firstImagePath = scannedImages.first;

        // Use this path to preview or upload
        print('Scanned image path: $firstImagePath');

        // Example: update your widget state
        setState(() {
          imagePath = firstImagePath;
        });
      }
    } catch (e) {
      print('Document scan failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: pickImage,
      child: DottedBorder(
        color: const Color(0xFF737373),
        strokeWidth: 1,
        dashPattern: const [3, 3],
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          color: AppColors.debugColor.withOpacity(0.3),
          height: imagePath != null ? 173 : 94,
          width: 360,
          child: imagePath != null
              ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/illustrations/greentick.svg',
                    height: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: AppText(
                      alignment: Alignment.centerLeft,
                      widget.label2,
                      color: AppColors.activeGreenText,
                      fontWeight: 500,
                      fontSize: 14,
                      lineHeightPercent: 125,
                    ),
                  ),
                  SvgPicture.asset(
                    widget.label,
                    height: 24,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Center(
                child: Image.file(
                  File(imagePath!),
                  height: 97,
                  width: 160,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          )


              : Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                widget.label,
                height: 24,
                alignment: Alignment.center,
                fit: BoxFit.contain,
              ),
              AppText(
                alignment: Alignment.center,
                widget.label1,
                color: AppColors.activeGreenText,
                fontWeight: 400,
                fontSize: 16,
                lineHeightPercent: 135,
              ),
            ],
          ),
        ),

      ),
    );
  }
}



