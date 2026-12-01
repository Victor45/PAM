import 'package:flutter/material.dart';
import 'package:lab2/common/star_row.dart';
import 'package:lab2/resources/app_text_styles.dart';

import '../resources/app_colors.dart';

class ReviewCard extends StatelessWidget{
  final String avatarUrl;
  final String name;
  final double rating;
  final String time;
  final String text;

  const ReviewCard({
    super.key,
    required this.avatarUrl,
    required this.name,
    required this.rating,
    required this.time,
    required this.text,
});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(avatarUrl),
              onBackgroundImageError: (_, __) {},
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.productPriceStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  StarRow(rating: rating, size: 14),
                ],
              ),
            ),
            Text(
              time,
              style: const TextStyle(
                  fontSize: 11,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                  height: 1.545,
                  color: Color(0xFFBDBDC7)
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          text,
          style: AppTextStyles.reviewsFooterStyle.copyWith(
            color: Color(0xFF30303F),
          )
        ),
      ],
    );
  }
}