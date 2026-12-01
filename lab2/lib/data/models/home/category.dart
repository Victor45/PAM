import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String name;
  final bool selected;
  final String iconUrl;

  const Category({
    required this.id,
    required this.name,
    required this.selected,
    required this.iconUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as String,
    name: json['name'] as String,
    selected: json['selected'] as bool,
    iconUrl: json['iconUrl'] as String,
  );

  @override
  List<Object?> get props => [id, name, selected, iconUrl];
}