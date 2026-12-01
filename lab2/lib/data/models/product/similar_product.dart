import 'package:equatable/equatable.dart';

class SimilarProduct extends Equatable {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;

  const SimilarProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
  });

  factory SimilarProduct.fromJson(Map<String, dynamic> json) => SimilarProduct(
    id: json['id'] as String,
    name: json['name'] as String,
    price: (json['price'] as num).toDouble(),
    currency: json['currency'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  @override
  List<Object?> get props => [id, name, price, currency, imageUrl];
}