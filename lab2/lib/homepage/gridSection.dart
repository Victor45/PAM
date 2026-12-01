import 'package:flutter/material.dart';
import 'package:lab2/data/models/home/category_promo.dart';
import 'package:lab2/resources/app_colors.dart';

class GridSection extends StatelessWidget {
  final List<CategoryPromo> promos;

  const GridSection({super.key, required this.promos});

  @override
  Widget build(BuildContext context) {
    if (promos.length < 2) return const SizedBox.shrink();

    return Row(
      children: [
        SizedBox(
          width: 160,
          child: _PromoCard(
            promo: promos[0],
            imageOnLeft: true,
            titleSize: 17,
            gap: 12,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
            child: _PromoCard(
              promo: promos[1],
              imageOnLeft: false,
              titleSize: 18,
              gap: 20,
            )
        )
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  final CategoryPromo promo;
  final bool imageOnLeft;
  final double titleSize;
  final double gap;

  const _PromoCard({
    required this.promo,
    required this.imageOnLeft,
    required this.titleSize,
    required this.gap,
});

  @override
  Widget build(BuildContext) {
    final image = Expanded(
        child: Image.network(
          promo.imageUrl,
          height: 194,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) => progress == null
              ? child
              : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          errorBuilder: (context, error, stack) =>
          const Center(child: Icon(Icons.broken_image)),
        ),
    );

    final text = Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              promo.category,
              style: TextStyle(
                fontSize: 13,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
                letterSpacing: 0.26,
                color: AppColors.bottomSectionsTextColor,
              ),
            ),
            SizedBox(height: gap),
            Text(
              promo.title,
              style: TextStyle(
                fontSize: titleSize,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );

    return Container(
      height: 194,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.bottomSectionsColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: imageOnLeft ? [image, text] : [text, image],
      ),
    );
  }
}