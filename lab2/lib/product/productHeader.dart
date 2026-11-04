import 'package:flutter/material.dart';

import '../commom/dots.dart';
import '../models/roundButton.dart';
import '../resources/app_colors.dart';

class ProductHeader extends StatelessWidget {
  const ProductHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 406,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            top: 60,
            left: 10,
            right: 0,
            child: Container(
              width: 234,
              height: 234,
              decoration: const BoxDecoration(
                color: Color(0xFFFBECE6),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 20,
            right: 0,
              child: Image.asset(
                'assets/images/girl.png',
                height: 531,
                fit: BoxFit.fitHeight,
              ),
            ),
            Positioned(
            left: 32,
            top: 16,
            child: RoundButton(
                icon: Icons.chevron_left,
                color: const Color(0xFF30303F),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          Positioned(
            right: 32,
            top: 16,
            child: RoundButton(
                icon: Icons.favorite,
                color: AppColors.heartColor,
              onPressed: () {},
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 12,
              child: Dots(color: AppColors.brownColor),
          ),
        ],
      ),
    );
  }
}