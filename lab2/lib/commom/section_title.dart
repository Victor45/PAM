import 'package:flutter/material.dart';
import 'package:lab2/resources/app_text_styles.dart';

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.sectionTitleStyle
        ),
        Text(
          'Show all',
          style: AppTextStyles.showAllStyle
        ),
      ],
    );
  }
}