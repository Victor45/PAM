import 'package:equatable/equatable.dart';
import 'package:lab2/data/models/home/feature_product.dart';

import 'category.dart';
import 'category_promo.dart';
import 'hero_banner.dart';
import 'new_collection.dart';
import 'top_collection.dart';
import 'recommended_product.dart';

class HomeData extends Equatable {
  final String storeName;
  final List<Category> categories;
  final List<HeroBanner> heroBanners;
  final List<FeatureProduct> featureProducts;
  final List<NewCollection> newCollections;
  final List<RecommendedProduct> recommended;
  final List<TopCollection> topCollections;
  final List<CategoryPromo> categoryPromos;

  const HomeData({
    required this.storeName,
    required this.categories,
    required this.heroBanners,
    required this.featureProducts,
    required this.newCollections,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) => HomeData(
    storeName: json['storeName'] as String,
    categories: (json['categories'] as List)
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList(),
    heroBanners: (json['heroBanners'] as List)
        .map((e) => HeroBanner.fromJson(e as Map<String, dynamic>))
        .toList(),
    featureProducts: (json['featureProducts'] as List)
        .map((e) => FeatureProduct.fromJson(e as Map<String, dynamic>))
        .toList(),
    newCollections: (json['newCollections'] as List)
        .map((e) => NewCollection.fromJson(e as Map<String, dynamic>))
        .toList(),
    recommended: (json['recommended'] as List)
        .map((e) => RecommendedProduct.fromJson(e as Map<String, dynamic>))
        .toList(),
    topCollections: (json['topCollections'] as List)
        .map((e) => TopCollection.fromJson(e as Map<String, dynamic>))
        .toList(),
    categoryPromos: (json['categoryPromos'] as List)
        .map((e) => CategoryPromo.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  @override
  List<Object?> get props => [
    storeName,
    categories,
    heroBanners,
    featureProducts,
    newCollections,
    recommended,
    topCollections,
    categoryPromos,
  ];
}
