import 'package:flutter/material.dart';

import '../models/collectionCard.dart';

class CollectionCards extends StatelessWidget{
  const CollectionCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CollectionCard(
          height: 141,
          subtitle: 'Sale up to 40%',
          title: 'FOR SLIM\n& BEAUTY',
          image: 'assets/images/slim_beauty.png',
          imageHeight: 134,
          circleSize: 86,
        ),
        const SizedBox(height: 16),
        CollectionCard(
          height: 210,
          subtitle: 'Summer Collection 2021',
          title: 'Most sexy\n& fabulous\ndesign',
          image: 'assets/images/summer_collection.png',
          imageHeight: 210,
          circleSize: 114,
          isTitleBold: true,
        ),
      ],
    );
  }
}