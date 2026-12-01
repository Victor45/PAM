import 'package:flutter/material.dart';
import 'package:lab2/common/star_row.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

class RatingSummary extends StatelessWidget {
  final double rating;
  final int ratingCount;

  const RatingSummary({
    super.key,
    required this.rating,
    required this.ratingCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(rating.toString(), style: AppTextStyles.ratingNrStyle),
        const SizedBox(width: 8),
        Text('OUT OF 5', style: AppTextStyles.ratingOutOfStyle),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            StarRow(rating: rating, size: 18),
            const SizedBox(height: 4),
            Text(ratingCount.toString(),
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