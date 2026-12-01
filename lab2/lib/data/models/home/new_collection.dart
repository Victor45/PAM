import 'package:equatable/equatable.dart';

class NewCollection extends Equatable {
  final String label;
  final String title;
  final String imageUrl;
  final String categoryId;

  const NewCollection({
    required this.label,
    required this.title,
    required this.imageUrl,
    required this.categoryId,
  });

  factory NewCollection.fromJson(Map<String, dynamic> json) => NewCollection(
    label: json['label'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
    categoryId: json['categoryId'] as String,
  );

  @override
  List<Object?> get props => [label, title, imageUrl, categoryId];
}