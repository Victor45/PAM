import 'dart:ui';

import 'package:equatable/equatable.dart';

class ColorVariant extends Equatable {
  final String id;
  final String name;
  final Color color;

  const ColorVariant({
    required this.id,
    required this.name,
    required this.color,
  });

  factory ColorVariant.fromJson(Map<String, dynamic> json) => ColorVariant(
    id: json['id'] as String,
    name: json['name'] as String,
    color: Color(
      int.parse((json['value'] as String).replaceFirst('#', '0xFF')),
    ),
  );

  @override
  List<Object?> get props => [id, name, color];
}