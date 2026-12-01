import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class CollectionCard extends StatelessWidget {
  final double height;
  final String subtitle;
  final String title;
  final String imageUrl;
  final double imageHeight;
  final double circleSize;
  final bool isTitleBold;

  const CollectionCard({
    super.key,
    required this.height,
    required this.subtitle,
    required this.title,
    required this.imageUrl,
    required this.imageHeight,
    required this.circleSize,
    this.isTitleBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.bottomSectionsColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 24,
            top: 0,
            bottom: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 0.8,
                      height: 12,
                      color: AppColors.partyBannerTextColor,
                    ),
                    const SizedBox(width: 6),
                    Padding(
                      padding: EdgeInsetsGeometry.only(top: 0.54),
                      child: Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.333,
                          fontFamily: 'GoogleSans',
                          fontWeight: FontWeight.w300,
                          color: Color(0xFF7A7A8C),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: isTitleBold ? FontWeight.w500 : FontWeight.w300,
                    color: isTitleBold
                        ? Color(0xFF353945)
                        : AppColors.partyBannerTextColor,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 40,
            top: (height - circleSize) / 2,
            child: Container(
              width: circleSize,
              height: circleSize,
              decoration: const BoxDecoration(
                color: Color(0xFFE9E9E9),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: (height - imageHeight) / 2,
            //bottom: 0,
            child: Image.network(
              imageUrl,
              height: imageHeight,
              width: imageHeight * 0.6,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : SizedBox(
                      height: imageHeight,
                      width: imageHeight * 0.6,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
              errorBuilder: (context, error, stack) => SizedBox(
                height: imageHeight,
                width: imageHeight * 0.6,
                child: const Icon(Icons.broken_image),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
