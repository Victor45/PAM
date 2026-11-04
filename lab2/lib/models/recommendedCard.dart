import 'package:flutter/material.dart';
import 'package:lab2/resources/app_text_styles.dart';

class RecommendedCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;

  const RecommendedCard({super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 203,
      height: 66,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F1F1)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(12),
            ),
            child: Image.asset(
              image,
              width: 66,
              height: 66,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.productNameStyle.copyWith(
                      color: Color(0xFF1D1F22)
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: AppTextStyles.productPriceStyle
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}