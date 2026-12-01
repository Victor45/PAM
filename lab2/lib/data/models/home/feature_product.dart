import 'package:equatable/equatable.dart';

class FeatureProduct extends Equatable {
  final String id;
  final String categoryId;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;

  const FeatureProduct({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
  });

  factory FeatureProduct.fromJson(Map<String, dynamic> json) => FeatureProduct(
    id: json['id'] as String,
    categoryId: json['categoryId'] as String,
    name: json['name'] as String,
    price: (json['price'] as num).toDouble(),
    currency: json['currency'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  @override
  List<Object?> get props => [id, categoryId, name, price, currency, imageUrl];
}