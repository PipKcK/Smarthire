import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final String text;
  final double fontSize;
  final int fontWeight; // 👈 pass number like 400, 500, 600
  final Color color;

  /// Line height control
  final double? lineHeightPx;
  final double? lineHeightPercent;

  /// Letter spacing control
  final double? letterSpacingPx;
  final double? letterSpacingPercent;

  /// Paragraph spacing (space below this text block, in px)
  final double paragraphSpacing;

  /// Alignment controls
  final TextAlign textAlign;           // horizontal (left, center, right, justify)
  final Alignment? alignment;          // vertical+horizontal (e.g. Alignment.center)

  const AppText(
      this.text, {
        super.key,
        this.fontSize = 14,
        this.fontWeight = 400,
        this.color = Colors.black,
        this.lineHeightPx,
        this.lineHeightPercent,
        this.letterSpacingPx,
        this.letterSpacingPercent,
        this.paragraphSpacing = 0,
        this.textAlign = TextAlign.start,
        this.alignment, // optional
      });

  /// Map int (100, 200 … 900) to Flutter's FontWeight.wXXX
  FontWeight get _mapFontWeight {
    switch (fontWeight) {
      case 100: return FontWeight.w100;
      case 200: return FontWeight.w200;
      case 300: return FontWeight.w300;
      case 400: return FontWeight.w400;
      case 500: return FontWeight.w500;
      case 600: return FontWeight.w600;
      case 700: return FontWeight.w700;
      case 800: return FontWeight.w800;
      case 900: return FontWeight.w900;
      default:  return FontWeight.normal;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Line height conversion
    double? finalLineHeight;
    if (lineHeightPx != null) {
      finalLineHeight = lineHeightPx! / fontSize;
    } else if (lineHeightPercent != null) {
      finalLineHeight = lineHeightPercent! / 100;
    }

    // Letter spacing conversion
    double? finalLetterSpacing;
    if (letterSpacingPx != null) {
      finalLetterSpacing = letterSpacingPx;
    } else if (letterSpacingPercent != null) {
      finalLetterSpacing = fontSize * (letterSpacingPercent! / 100);
    }

    Widget textWidget = Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: _mapFontWeight,
        color: color,
        height: finalLineHeight,
        letterSpacing: finalLetterSpacing,
      ),
    );

    // Add paragraph spacing
    textWidget = Padding(
      padding: EdgeInsets.only(bottom: paragraphSpacing),
      child: textWidget,
    );

    // Add alignment wrapper if provided
    if (alignment != null) {
      textWidget = Align(alignment: alignment!, child: textWidget);
    }

    return textWidget;
  }
}
