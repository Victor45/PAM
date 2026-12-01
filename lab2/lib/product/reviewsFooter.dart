import 'package:flutter/material.dart';

import '../resources/app_text_styles.dart';

class ReviewsFooter extends StatelessWidget {
  final int reviewCount;

  const ReviewsFooter({super.key, required this.reviewCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('$reviewCount Reviews', style: AppTextStyles.reviewsFooterStyle),
        const Spacer(),
        Text('WRITE A REVIEW', style: AppTextStyles.reviewsFooterStyle),
        const SizedBox(width: 6),
        Image.asset(
          'assets/icons/Pencil.png',
          width: 16,
          height: 16,
          fit: BoxFit.contain,
          color: const Color(0xFFC8C7CC),
        ),
      ],
    );
  }
}