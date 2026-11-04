import 'package:flutter/material.dart';
import 'package:lab2/models/sectionDivider.dart';
import 'package:lab2/product/colorSizeSection.dart';
import 'package:lab2/product/descriptionText.dart';
import 'package:lab2/product/nameAndPrice.dart';
import 'package:lab2/models/reviewCard.dart';
import 'package:lab2/product/reviewsFooter.dart';
import 'package:lab2/product/similarList.dart';
import 'package:lab2/product/rows.dart';
import 'package:lab2/commom/extend_title.dart';
import 'package:lab2/product/ratingSummary.dart';
import 'package:lab2/product/starsRating.dart';

import '../resources/app_colors.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(32, 32, 32, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const NameAndPrice(),
          const SizedBox(height: 8),
          const StarsRating(),
          SectionDivider(),
          const ColorSizeSection(),
          SectionDivider(),
          const ExtendTitle(title: 'Description'),
          SectionDivider(),
          const DescriptionText(),
          SectionDivider(),
          const ExtendTitle(title: 'Reviews'),
          SectionDivider(),
          const RatingSummary(),
          const SizedBox(height: 20),
          ...ratingRows(),
          const SizedBox(height: 8),
          const ReviewsFooter(),
          const SizedBox(height: 16),
          const ReviewCard(
              avatar: 'assets/images/jeniffer.png',
              name: 'Jennifer Rose', 
              time: '5m ago', 
              text: 'I love it. Awesome customer service!! Helped me out with adding an additional item to my order. Thanks again!'
          ),
          const SizedBox(height: 24),
          const ReviewCard(
              avatar: 'assets/images/kelly.png',
              name: 'Kelly Rihana',
              time: '9m ago',
              text: 'Im very happy with order, It was delivered on and good quality. Recommended!'
          ),
          SectionDivider(),
          const ExtendTitle(title: 'Similar products'),
          SectionDivider(),
          const SimilarList(),
          // const SizedBox(height: 16),
        ],
      ),
    );
  }
}