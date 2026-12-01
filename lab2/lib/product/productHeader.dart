import 'package:flutter/material.dart';
import 'package:lab2/data/models/product/product.dart';

import '../common/dots.dart';
import '../widget_models/roundButton.dart';
import '../resources/app_colors.dart';

class ProductHeader extends StatefulWidget {
  final List<String> imageUrls;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const ProductHeader({
    super.key,
    required this.imageUrls,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  State<ProductHeader> createState() => _ProductHeaderState();
}

class _ProductHeaderState extends State<ProductHeader> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 406,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            child: PageView.builder(
              itemCount: widget.imageUrls.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) => Image.network(
              widget.imageUrls[index],
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
              errorBuilder: (context, error, stack) =>
              const Center(child: Icon(Icons.broken_image)),
              ),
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
                icon: widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: AppColors.heartColor,
              onPressed: widget.onFavorite,
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 12,
            child: Dots(count: widget.imageUrls.length, activeIndex: _currentIndex, color: AppColors.brownColor),
          ),
        ],
      ),
    );
  }
}