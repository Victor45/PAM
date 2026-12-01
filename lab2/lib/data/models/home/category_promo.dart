import 'package:equatable/equatable.dart';

class CategoryPromo extends Equatable {
  final String id;
  final String categoryId;
  final String category;
  final String title;
  final String imageUrl;

  const CategoryPromo({
    required this.id,
    required this.categoryId,
    required this.category,
    required this.title,
    required this.imageUrl,
  });

  factory CategoryPromo.fromJson(Map<String, dynamic> json) => CategoryPromo(
    id: json['id'] as String,
    categoryId: json['categoryId'] as String,
    category: json['category'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  @override
  List<Object?> get props => [id, categoryId, category, title, imageUrl];
}