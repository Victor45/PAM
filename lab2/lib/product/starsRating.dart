
import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class StarsRating extends StatelessWidget{
  final double rating;
  final int ratingCount;

  const StarsRating({super.key, required this.rating, required this.ratingCount});
  
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (int i = 1; i <= 5; i++)
          Icon(
            rating >= i
                ? Icons.star
                : rating >= i - 0.5
                ? Icons.star_half
                : Icons.star_border,
            size: 20,
            color: AppColors.greenColor,
          ),
        SizedBox(width: 6),
        Text(
          '($ratingCount)', style: const TextStyle(
            fontSize: 12,
            height: 1.333,
            fontFamily: 'GoogleSans',
            color: Color(0xFF1D1F22)
        ),
        ),
      ],
    );
  }
}