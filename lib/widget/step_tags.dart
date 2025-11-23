import 'package:flutter/material.dart';
import 'package:smarthire/widget/app_text.dart';

enum StepStatus { active, upcoming, completed }

class Tag extends StatelessWidget {
  final String text;
  final StepStatus status;
  const Tag(this.text, this.status, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Colors & typography per status
    Color borderColor, textColor, bg;
    double fontSize;
    FontWeight fw;

    switch (status) {
      case StepStatus.active:
        borderColor = Colors.green;
        textColor = Colors.green;
        bg = Colors.transparent;
        fontSize = 12;
        fw = FontWeight.w600;
        break;
      case StepStatus.upcoming:
        borderColor = Colors.grey;
        textColor = Colors.grey;
        bg = Colors.transparent;
        fontSize = 11;
        fw = FontWeight.w400;
        break;
      case StepStatus.completed:
        borderColor = Colors.white;
        textColor = Colors.white;
        bg = Colors.green;
        fontSize = 12;
        fw = FontWeight.w600;
        break;
    }

    // Map FontWeight → int
    var fontWeightINT = 400;
    if (fw == FontWeight.w600) fontWeightINT = 600;
    if (fw == FontWeight.w400) fontWeightINT = 400;

    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: borderColor, width: 2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: AppText(
        text,
        fontSize: fontSize,
        fontWeight: fontWeightINT,
        lineHeightPercent: 125,
        color: textColor,
      ),
    );
  }
}

class Tags extends StatelessWidget {
  final List<Tag> tags;
  const Tags(this.tags, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < tags.length; i++) {
      children.add(Expanded(child: SizedBox(height: double.infinity, child: tags[i])));
      if (i != tags.length - 1) children.add(const SizedBox(width: 8));
    }

    return Container(
      width: 360,
      height: 58,
      padding: const EdgeInsets.all(8),
      child: Row(children: children),
    );
  }
}
