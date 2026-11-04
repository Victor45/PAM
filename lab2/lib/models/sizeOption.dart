import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class SizeOption extends StatelessWidget {
  final String size;
  final bool isSelected;

  const SizeOption({
    super.key,
    required this.size,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 16.5,
      backgroundColor: isSelected
          ? AppColors.selectedSizeColor
          : AppColors.unselectedSizeColor,
      child: Text(
        size,
        style: TextStyle(
          fontSize: 12,
          fontFamily: 'GoogleSans',
          fontWeight: FontWeight.w500,
          color: isSelected
              ? AppColors.selectedSizeTextColor
              : AppColors.unselectedSizeTextColor,
        ),
      ),
    );
  }
}