import 'package:flutter/material.dart';
import 'package:lab2/data/models/home/top_collection.dart';

import '../widget_models/collectionCard.dart';

class CollectionCards extends StatelessWidget {
  final List<TopCollection> collections;

  const CollectionCards({super.key, required this.collections});

  @override
  Widget build(BuildContext context) {

    debugPrint('topCollections: ${collections.length}');

    return Column(
      children: [
        for (int i = 0; i < collections.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          CollectionCard(
            height: i == 0 ? 141 : 210,
            subtitle: collections[i].label,
            title: i == 0
                ? collections[i].title.replaceAll(' & ', '\n& ')
                : collections[i].title
                .replaceFirst(' & ', '\n& ')
                .replaceFirst(' design', '\ndesign'),
            imageUrl: collections[i].imageUrl,
            imageHeight: i == 0 ? 141 : 210,
            circleSize: i == 0 ? 86 : 114,
            isTitleBold: i != 0,
          ),
        ],
      ],
    );
  }
}
