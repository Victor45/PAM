import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class DescriptionText extends StatelessWidget {
  const DescriptionText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text:
            'Sportswear is no longer under culture, '
            'it is no longer indie or cobbled together '
            'as it once was. Sport is fashion today. '
            'The top is oversized in fit and style, '
            'may need to size down.   ',
        style: const TextStyle(
          fontSize: 12,
          height: 1.667,
          fontFamily: 'GoogleSans',
          fontWeight: FontWeight.w400,
          color: Color(0xFF1D1F22),
        ),
        children: [
          TextSpan(
            text: 'Read more',
            style: TextStyle(
              color: AppColors.greenColor,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.greenColor,
            ),
          ),
        ],
      ),
    );
  }
}
