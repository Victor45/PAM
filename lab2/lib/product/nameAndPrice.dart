import 'package:flutter/material.dart';

class NameAndPrice extends StatelessWidget{
  final String name;
  final String price;

  const NameAndPrice({super.key, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
        child: Text(
          name,
          style: TextStyle(
              fontSize: 18,
              fontFamily: 'GoogleSans',
              fontWeight: FontWeight.w700,
              color: Color(0xFF1D1F22)
          ),
        ),
        ),
        const SizedBox(width: 8),
        Text(
          price,
          style: TextStyle(
              fontSize: 26,
              fontFamily: 'GoogleSans',
              height: 1.41,
              fontWeight: FontWeight.w700
          ),
        ),
      ],
    );
  }
}