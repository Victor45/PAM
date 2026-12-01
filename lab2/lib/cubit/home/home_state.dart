import 'package:equatable/equatable.dart';
import 'package:lab2/data/models/home/feature_product.dart';
import 'package:lab2/data/models/home/hero_banner.dart';
import 'package:lab2/data/models/home/home_data.dart';
import 'package:lab2/data/models/home/new_collection.dart';
import 'package:lab2/data/models/home/recommended_product.dart';
import 'package:lab2/data/models/home/top_collection.dart';

import '../../data/models/home/category_promo.dart';

sealed class HomeState extends Equatable{
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState{
  const HomeLoading();
}

sealed class HomeLoaded extends HomeState{
  final HomeData data;
  final String selectedCategoryId;

  const HomeLoaded(this.data, this.selectedCategoryId);

  List<FeatureProduct> get visibleFeatured => data.featureProducts
       .where((p) => p.categoryId == selectedCategoryId)
       .toList();

  List<RecommendedProduct> get visibleRecommended => data.recommended
      .where((p) => p.categoryId == selectedCategoryId)
      .toList();

  HeroBanner? get visibleHeroBanner => data.heroBanners
      .where((b) => b.categoryId == selectedCategoryId)
      .firstOrNull;

  NewCollection? get visibleNewCollection => data.newCollections
      .where((c) => c.categoryId == selectedCategoryId)
      .firstOrNull;

  List<TopCollection> get visibleTopCollection => data.topCollections
      .where((c) => c.categoryId == selectedCategoryId)
      .toList();

  List<CategoryPromo> get visibleCategoryPromos => data.categoryPromos
      .where((p) => p.categoryId == selectedCategoryId)
      .toList();

  @override
  List<Object?> get props => [data, selectedCategoryId];
}

class HomeSuccess extends HomeLoaded{
  const HomeSuccess(super.data, super.selectedCategoryId);
}

class HomeEmpty extends HomeLoaded{
  const HomeEmpty(super.data, super.selectedCategoryId);
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}