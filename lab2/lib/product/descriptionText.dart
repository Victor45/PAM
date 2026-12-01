import 'dart:math';

import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class DescriptionText extends StatelessWidget {
  final String text;
  final bool expanded;
  final VoidCallback onToggle;

  const DescriptionText({
    super.key,
    required this.text,
    required this.expanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          maxLines: expanded ? null : 2,
          overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            height: 1.667,
            fontFamily: 'GoogleSans',
            fontWeight: FontWeight.w400,
            color: Color(0xFF1D1F22),
          ),
        ),
        GestureDetector(
          onTap: onToggle,
          child: Text(
            expanded ? 'Read less' : 'Read more',
            style: TextStyle(
              fontSize: 12,
              height: 1.667,
              fontFamily: 'GoogleSans',
              color: AppColors.greenColor,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.greenColor,
            ),
          ),
        ),
      ]
    );
  }
}
