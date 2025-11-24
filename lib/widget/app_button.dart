import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

class AppButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final double paddingTB;
  final double paddingLR;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String? routeName;
  final VoidCallback? onPressed;

  const AppButton({
    super.key,
    required this.text,
    this.width,
    this.height,
    this.paddingTB = 12,
    this.paddingLR = 20,
    this.backgroundColor,
    this.foregroundColor,
    this.routeName,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null || routeName != null;

    final Color bg = isEnabled
        ? (backgroundColor ?? AppColors.red)
        : AppColors.grey300;

    final Color fg = isEnabled
        ? (foregroundColor ?? Colors.white)
        : AppColors.grey400;

    final VoidCallback? handler = isEnabled
        ? (onPressed ??
        (routeName != null
            ? () => Navigator.of(context).pushNamed(routeName!)
            : null))
        : null;

    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: handler,
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: paddingTB, horizontal: paddingLR),
          backgroundColor: bg,
          foregroundColor: fg,
          shape: const StadiumBorder(),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: AppText(
          text,
          color: fg,
          fontWeight: 700,
          fontSize: 16,
          lineHeightPercent: 125,
        ),
      ),
    );
  }
}

/*
class UploadButton extends StatelessWidget {
  final VoidCallback onPressed;

  const UploadButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          elevation: 0,
        ),
        child: SvgPicture.asset(
          'assets/illustration/upload_icon.svg',
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}
*/

class UploadButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String assetPath;       // SVG path (upload/scan/etc.)
  final double width;           // button width
  final double height;          // button height
  final EdgeInsetsGeometry padding;

  const UploadButton({
    super.key,
    required this.onPressed,
    required this.assetPath,
    this.width = 154,
    this.height = 100,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 19),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          backgroundColor: Colors.white,
        ),
        child: Container(
          padding: padding,
          child: SvgPicture.asset(
            assetPath,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}

