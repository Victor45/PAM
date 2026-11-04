
import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class StarsRating extends StatelessWidget{
  const StarsRating({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Icon(Icons.star, size: 20, color: AppColors.greenColor),
        Icon(Icons.star, size: 20, color: AppColors.greenColor),
        Icon(Icons.star, size: 20, color: AppColors.greenColor),
        Icon(Icons.star, size: 20, color: AppColors.greenColor),
        Icon(Icons.star, size: 20, color: AppColors.greenColor),
        SizedBox(width: 6),
        Text('(83)', style: TextStyle(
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