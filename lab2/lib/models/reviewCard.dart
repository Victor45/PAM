import 'package:flutter/material.dart';
import 'package:lab2/resources/app_text_styles.dart';

import '../resources/app_colors.dart';

class ReviewCard extends StatelessWidget{
  final String avatar;
  final String name;
  final String time;
  final String text;

  const ReviewCard({
    super.key,
    required this.avatar,
    required this.name,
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
              backgroundImage: AssetImage(avatar),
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
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: AppColors.greenColor),
                      Icon(Icons.star, size: 14, color: AppColors.greenColor),
                      Icon(Icons.star, size: 14, color: AppColors.greenColor),
                      Icon(Icons.star, size: 14, color: AppColors.greenColor),
                      Icon(Icons.star, size: 14, color: AppColors.greenColor),
                    ],
                  ),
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