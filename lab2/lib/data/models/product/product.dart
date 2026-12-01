import 'package:equatable/equatable.dart';

import 'similar_product.dart';
import 'color_variant.dart';
import 'product_actions.dart';
import 'rating_breakdown.dart';
import 'review.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String mainImageUrl;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<ColorVariant> availableColors;
  final String selectedColor;
  final List<String> availableSizes;
  final String selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingBreakdown> ratingBreakdown;
  final List<Review> reviews;
  final List<SimilarProduct> similarProducts;
  final ProductActions actions;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.mainImageUrl,
    required this.galleryImageUrls,
    required this.rating,
    required this.ratingCount,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.availableColors,
    required this.selectedColor,
    required this.availableSizes,
    required this.selectedSize,
    required this.sizeAvailability,
    required this.ratingBreakdown,
    required this.reviews,
    required this.similarProducts,
    required this.actions,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as String,
    name: json['name'] as String,
    price: (json['price'] as num).toDouble(),
    currency: json['currency'] as String,
    mainImageUrl: json['mainImageUrl'] as String,
    galleryImageUrls: List<String>.from(json['galleryImageUrls'] as List),
    rating: (json['rating'] as num).toDouble(),
    ratingCount: json['ratingCount'] as int,
    reviewCount: json['reviewCount'] as int,
    description: json['description'] as String,
    descriptionExpanded: json['descriptionExpanded'] as bool,
    availableColors: (json['availableColors'] as List)
        .map((e) => ColorVariant.fromJson(e as Map<String, dynamic>))
        .toList(),
    selectedColor: json['selectedColor'] as String,
    availableSizes: List<String>.from(json['availableSizes'] as List),
    selectedSize: json['selectedSize'] as String,
    sizeAvailability:
    Map<String, bool>.from(json['sizeAvailability'] as Map),
    ratingBreakdown: (json['ratingBreakdown'] as List)
        .map((e) => RatingBreakdown.fromJson(e as Map<String, dynamic>))
        .toList(),
    reviews: (json['reviews'] as List)
        .map((e) => Review.fromJson(e as Map<String, dynamic>))
        .toList(),
    similarProducts: (json['similarProducts'] as List)
        .map((e) => SimilarProduct.fromJson(e as Map<String, dynamic>))
        .toList(),
    actions:
    ProductActions.fromJson(json['actions'] as Map<String, dynamic>),
  );

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    currency,
    mainImageUrl,
    galleryImageUrls,
    rating,
    ratingCount,
    reviewCount,
    description,
    descriptionExpanded,
    availableColors,
    selectedColor,
    availableSizes,
    selectedSize,
    sizeAvailability,
    ratingBreakdown,
    reviews,
    similarProducts,
    actions,
  ];
}