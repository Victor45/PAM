import 'package:flutter/material.dart';

import '../commom/dots.dart';
import '../resources/app_text_styles.dart';

class AutumnBanner extends StatelessWidget {
  const AutumnBanner({super.key});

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
            Image.asset(
              'assets/images/autumncollection.png',
              fit: BoxFit.cover,
            ),
            Positioned(
                left: 220,
                top: 20,
                child: Text(
                    'Autumn\nCollection\n2021',
                    style: AppTextStyles.autumnBannerStyle,
                )
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 8,
              child: Dots(),
            ),
          ],
        ),
      ),
    );
  }
}