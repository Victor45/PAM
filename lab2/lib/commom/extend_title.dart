import 'package:flutter/material.dart';

class ExtendTitle extends StatelessWidget {
  final String title;

  const ExtendTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'GoogleSans',
            height: 1.41,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Icon(Icons.keyboard_arrow_down),
      ],
    );
  }
}