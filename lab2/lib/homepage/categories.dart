import 'package:flutter/material.dart';
import 'package:lab2/data/models/home/category.dart';

import '../widget_models/categoryItem.dart';

class Categories extends StatelessWidget {
  final List<Category> categories;
  final String selectedId;
  final ValueChanged<String> onSelected;

  const Categories({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: categories
          .map(
            (c) => CategoryItem(
              iconUrl: c.iconUrl,
              label: c.name,
              selected: c.id == selectedId,
              onTap: () => onSelected(c.id),
            ),
          )
          .toList(),
    );
  }
}
