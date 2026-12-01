import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class SizeOption extends StatelessWidget {
  final String size;
  final bool isSelected;
  final bool isAvailable;
  final VoidCallback? onTap;

  const SizeOption({
    super.key,
    required this.size,
    this.isSelected = false,
    this.isAvailable = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isAvailable ? onTap : null,
      child: Opacity(
        opacity: isAvailable ? 1 : 0.4,
        child: CircleAvatar(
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
        ),
      ),
    );
  }
}
