import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class LanguageChip extends StatelessWidget {
  final String label;
  final ValueChanged<String>? onSelected;
  const LanguageChip({super.key, this.label = 'English', this.onSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 60,

      child: Center(

        child: Container(
          width: 98,
          height: 32,
          //alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4), // chip 4px top/bottom
            child: PopupMenuButton<String>(
              tooltip: 'Language',
              offset: const Offset(0, 0),
              itemBuilder: (ctx) => const [
                PopupMenuItem(value: 'en', child: Text('English')),
                PopupMenuItem(value: 'hi', child: Text('हिंदी')),
              ],
              onSelected: onSelected,
              child: Container(
                constraints: const BoxConstraints.tightFor(width: 98, height: 32), // Fixed chip size
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.chipBorder, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    const Icon(Icons.keyboard_arrow_down, size: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
