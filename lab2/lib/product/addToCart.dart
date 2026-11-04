import 'package:flutter/material.dart';

class AddToCart extends StatelessWidget{
  const AddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 80,
      decoration: const BoxDecoration(
        color: Color(0xFF343434),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/icons/Bag.png',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            color: Colors.white,
          ),
          SizedBox(width: 12),
          Text(
            'Add To Cart',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              height: 1.41,
              fontFamily: 'GoogleSans',
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
