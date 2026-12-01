import 'package:flutter/material.dart';

import '../common/dots.dart';
import '../data/models/home/hero_banner.dart';
import '../resources/app_text_styles.dart';

class AutumnBanner extends StatelessWidget {
  final HeroBanner banner;

  const AutumnBanner({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              banner.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
              errorBuilder: (context, error, stack) =>
              const Center(child: Icon(Icons.broken_image)),
            ),
            Positioned(
                left: 220,
                top: 20,
                child: Text(
                    banner.title.replaceAll(' ', '\n'),
                    style: AppTextStyles.autumnBannerStyle,
                )
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 8,
              child: Dots(
                count: banner.slides,
                activeIndex: banner.activeSlide,
              ),
            ),
          ],
        ),
      ),
    );
  }
}