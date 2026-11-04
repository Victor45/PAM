import 'package:flutter/material.dart';
import 'package:lab2/models/colorOption.dart';
import 'package:lab2/models/sizeOption.dart';

import '../resources/app_text_styles.dart';

class ColorSizeSection extends StatelessWidget{
  const ColorSizeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Color',
                style: AppTextStyles.colorSizeStyle,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ColorOption(color: Color(0xFFE7C0A7), isSelected: true),
                  const SizedBox(width: 12),
                  ColorOption(color: Colors.black),
                  const SizedBox(width: 12),
                  ColorOption(color: Color(0xFFEE6969))
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                'Size',
                style: AppTextStyles.colorSizeStyle,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                SizeOption(size: 'S'),
                const SizedBox(width: 8),
                SizeOption(size: 'M'),
                const SizedBox(width: 8),
                SizeOption(size: 'L', isSelected: true),
              ],
            ),
          ],
        )
      ],
    );
  }
}