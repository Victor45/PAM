import 'package:equatable/equatable.dart';

class HeroBanner extends Equatable {
  final String id;
  final String categoryId;
  final String title;
  final String imageUrl;
  final String action;
  final int slides;
  final int activeSlide;

  const HeroBanner({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.imageUrl,
    required this.action,
    required this.slides,
    required this.activeSlide,
  });

  factory HeroBanner.fromJson(Map<String, dynamic> json) => HeroBanner(
    id: json['id'] as String,
    categoryId: json['categoryId'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
    action: json['action'] as String,
    slides: json['slides'] as int,
    activeSlide: json['activeSlide'] as int,
  );

  @override
  List<Object?> get props => [id, categoryId, title, imageUrl, action, slides, activeSlide];
}