import 'package:flutter/material.dart';

import '../models/categoryItem.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategoryItem(
          icon: 'assets/icons/Women_sign.png',
          label: 'Women',
          selected: true,
        ),
        CategoryItem(icon: 'assets/icons/Men_sign.png', label: 'Men'),
        CategoryItem(
          icon: 'assets/icons/Accessories.png',
          label: 'Accessories',
        ),
        CategoryItem(icon: 'assets/icons/Beauty.png', label: 'Beauty'),
      ],
    );
  }
}
