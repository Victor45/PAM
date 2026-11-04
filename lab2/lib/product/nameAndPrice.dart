import 'package:flutter/material.dart';

class NameAndPrice extends StatelessWidget{
  const NameAndPrice({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Sportwear Set',
          style: TextStyle(
              fontSize: 18,
              fontFamily: 'GoogleSans',
              fontWeight: FontWeight.w700,
              color: Color(0xFF1D1F22)
          ),
        ),
        Text(
          '\$ 80.00',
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