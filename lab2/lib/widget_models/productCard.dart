import 'package:flutter/material.dart';
import 'package:lab2/resources/app_text_styles.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                imageUrl,
                width: 126,
                height: 172,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) => progress == null
                    ? child
                    : const SizedBox(
                  width: 126,
                  height: 172,
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorBuilder: (context, error, stack) => const SizedBox(
                  width: 126,
                  height: 172,
                  child: Center(child: Icon(Icons.broken_image)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.productNameStyle,
            ),
            const SizedBox(height: 4),
            Text(price, style: AppTextStyles.productPriceStyle),
          ],
        ),
      ),
    );
  }
}
