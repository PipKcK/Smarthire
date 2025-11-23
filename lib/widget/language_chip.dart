import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class LanguageChip extends StatelessWidget {
  final String label;
  final ValueChanged<String>? onSelected;

  const LanguageChip({
    super.key,
    this.label = 'English',
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0), // built-in spacing from screen edge
      child: PopupMenuButton<String>(
        tooltip: 'Language',
        itemBuilder: (ctx) => const [
          PopupMenuItem(value: 'en', child: Text('English')),
          PopupMenuItem(value: 'hi', child: Text('हिंदी')),
        ],
        onSelected: onSelected,
        offset: const Offset(0, 36),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: ShapeDecoration(
            color: AppColors.white,
            shape: StadiumBorder(
              side: BorderSide(color: AppColors.chipBorder, width: 1),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
