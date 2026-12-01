import 'package:equatable/equatable.dart';

class ProductActions extends Equatable {
  final bool isFavorite;
  final bool canAddToCart;
  final String addToCartLabel;

  const ProductActions({
    required this.isFavorite,
    required this.canAddToCart,
    required this.addToCartLabel,
  });

  factory ProductActions.fromJson(Map<String, dynamic> json) => ProductActions(
    isFavorite: json['isFavorite'] as bool,
    canAddToCart: json['canAddToCart'] as bool,
    addToCartLabel: json['addToCartLabel'] as String,
  );

  @override
  List<Object?> get props => [isFavorite, canAddToCart, addToCartLabel];
}