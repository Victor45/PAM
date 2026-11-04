import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class SectionDivider extends StatelessWidget {
  final double top;
  final double bottom;

  const SectionDivider({
    super.key,
    this.top = 16,
    this.bottom = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: top),
        Divider(
          color: AppColors.lineSeparatorColor,
          height: 1,
        ),
        SizedBox(height: bottom),
      ],
    );
  }
}