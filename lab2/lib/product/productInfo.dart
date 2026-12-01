import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab2/cubit/product/product_state.dart';
import 'package:lab2/widget_models/sectionDivider.dart';
import 'package:lab2/product/colorSizeSection.dart';
import 'package:lab2/product/descriptionText.dart';
import 'package:lab2/product/nameAndPrice.dart';
import 'package:lab2/widget_models/reviewCard.dart';
import 'package:lab2/product/reviewsFooter.dart';
import 'package:lab2/product/similarList.dart';
import 'package:lab2/product/rows.dart';
import 'package:lab2/common/extend_title.dart';
import 'package:lab2/product/ratingSummary.dart';
import 'package:lab2/product/starsRating.dart';

import '../cubit/product/product_cubit.dart';
import '../data/models/product/product.dart';


class ProductInfo extends StatelessWidget {
  final ProductSuccess state;

  const ProductInfo({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final product = state.product;
    final cubit = context.read<ProductCubit>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(32, 32, 32, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NameAndPrice(
            name: product.name,
            price: '${product.currency} ${product.price.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 8),
          StarsRating(rating: product.rating, ratingCount: product.ratingCount),
          SectionDivider(),
          ColorSizeSection(
            colors: product.availableColors,
            selectedColorId: state.selectedColorId,
            onColorSelected: cubit.selectColor,
            sizes: product.availableSizes,
            sizeAvailability: product.sizeAvailability,
            selectedSize: state.selectedSize,
            onSizeSelected: cubit.selectSize,
          ),
          SectionDivider(),
          const ExtendTitle(title: 'Description'),
          SectionDivider(),
          DescriptionText(
            text: product.description,
            expanded: state.descriptionExpanded,
            onToggle: cubit.toggleDescription,
          ),
          SectionDivider(),
          const ExtendTitle(title: 'Reviews'),
          SectionDivider(),
          RatingSummary(rating: product.rating, ratingCount: product.ratingCount),
          const SizedBox(height: 20),
          ...ratingRows(product.ratingBreakdown),
          const SizedBox(height: 8),
          ReviewsFooter(reviewCount: product.reviewCount),
          const SizedBox(height: 16),
          for (int i = 0; i < product.reviews.length; i++) ...[
            if (i > 0) const SizedBox(height: 24),
            ReviewCard(
              avatarUrl: product.reviews[i].avatarUrl,
              name: product.reviews[i].author,
              rating: product.reviews[i].rating,
              time: product.reviews[i].createdAtLabel,
              text: product.reviews[i].text,
            ),
          ],
          SectionDivider(),
          const ExtendTitle(title: 'Similar products'),
          SectionDivider(),
          SimilarList(products: product.similarProducts),
          // const SizedBox(height: 16),
        ],
      ),
    );
  }
}