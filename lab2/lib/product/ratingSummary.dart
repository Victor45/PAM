import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

class RatingSummary extends StatelessWidget {
  const RatingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '4.9',
          style: AppTextStyles.ratingNrStyle,
        ),
        const SizedBox(width: 8),
        Text(
          'OUT OF 5',
          style: AppTextStyles.ratingOutOfStyle,
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: List.generate(
                5,
                    (_) => Icon(Icons.star, size: 18, color: AppColors.greenColor),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '83 ratings',
              style: AppTextStyles.categoryStyle.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.ratingGray
              )
            ),
          ],
        ),
      ],
    );
  }
}