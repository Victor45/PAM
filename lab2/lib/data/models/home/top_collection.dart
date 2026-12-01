import 'package:equatable/equatable.dart';

class TopCollection extends Equatable {
  final String id;
  final String categoryId;
  final String label;
  final String title;
  final String imageUrl;

  const TopCollection({
    required this.id,
    required this.categoryId,
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  factory TopCollection.fromJson(Map<String, dynamic> json) => TopCollection(
    id: json['id'] as String,
    categoryId: json['categoryId'] as String,
    label: json['label'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  @override
  List<Object?> get props => [id, categoryId, label, title, imageUrl];
}