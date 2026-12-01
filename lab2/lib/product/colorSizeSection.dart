import 'package:flutter/material.dart';
import 'package:lab2/data/models/product/color_variant.dart';
import 'package:lab2/widget_models/colorOption.dart';
import 'package:lab2/widget_models/sizeOption.dart';

import '../resources/app_text_styles.dart';

class ColorSizeSection extends StatelessWidget {
  final List<ColorVariant> colors;
  final String selectedColorId;
  final ValueChanged<String> onColorSelected;
  final List<String> sizes;
  final Map<String, bool> sizeAvailability;
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;

  const ColorSizeSection({
    super.key,
    required this.colors,
    required this.selectedColorId,
    required this.onColorSelected,
    required this.sizes,
    required this.sizeAvailability,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Color', style: AppTextStyles.colorSizeStyle),
              const SizedBox(height: 16),
              Row(
                children: [
                  for (int i = 0; i < colors.length; i++) ...[
                    if (i > 0) const SizedBox(width: 12),
                    ColorOption(
                      color: colors[i].color,
                      isSelected: colors[i].id == selectedColorId,
                      onTap: () => onColorSelected(colors[i].id),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Size', style: AppTextStyles.colorSizeStyle),
            const SizedBox(height: 16),
            Row(
              children: [
                for (int i = 0; i < sizes.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  SizeOption(
                    size: sizes[i],
                    isSelected: sizes[i] == selectedSize,
                    isAvailable: sizeAvailability[sizes[i]] ?? false,
                    onTap: () => onSizeSelected(sizes[i]),
                  ),
                ],
              ],
            ),
          ],
        ),
      ],
    );
  }
}
