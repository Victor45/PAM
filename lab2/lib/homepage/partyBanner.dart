import 'package:flutter/material.dart';
import 'package:lab2/data/models/home/new_collection.dart';
import 'package:lab2/resources/app_colors.dart';

class PartyBanner extends StatelessWidget {
  final NewCollection collection;

  const PartyBanner({super.key, required this.collection});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 158,
      color: AppColors.bottomSectionsColor,
      child: Stack(
        children: [
          Positioned(
            left: 64,
            top: 32,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 0.8,
                      height: 12,
                      color: AppColors.partyBannerTextColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      collection.label,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.333,
                        fontFamily: 'GoogleSans',
                        fontWeight: FontWeight.w400,
                        color: AppColors.partyBannerTextColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  collection.title.replaceFirst(' & ', '\n& '),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF353945),
                  ),
                ),
              ],
            ),
          ),
          // Positioned(
          //   right: 32,
          //   top: 13,
          //   child: Container(
          //     width: 132,
          //     height: 132,
          //     alignment: Alignment.center,
          //     decoration: const BoxDecoration(
          //       color: Color(0xFFE9E9E9),
          //       shape: BoxShape.circle,
          //     ),
          //     child: Container(
          //       width: 102,
          //       height: 102,
          //       decoration: const BoxDecoration(
          //         color: Color(0xFFE2E2E2),
          //         shape: BoxShape.circle,
          //       ),
          //     ),
          //   ),
          // ),
          Positioned(
            right: 40,
            bottom: 0,
            child: Image.network(
              collection.imageUrl,
              height: 158,
              width: 119,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const SizedBox(
                      height: 158,
                      width: 119,
                      child: Center(child: CircularProgressIndicator()),
                    ),
              errorBuilder: (context, error, stack) => const SizedBox(
                height: 158,
                width: 119,
                child: Icon(Icons.broken_image),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
