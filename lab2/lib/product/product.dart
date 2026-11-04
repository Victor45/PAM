import 'package:flutter/material.dart';
import 'package:lab2/product/productHeader.dart';
import 'package:lab2/product/productInfo.dart';
import 'package:lab2/product/addToCart.dart';

import '../resources/app_colors.dart';

class ProductPage extends StatelessWidget{
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.productBGColor,
      body: const SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ProductHeader(),
              ProductInfo(),
              AddToCart(),
            ],
          ),
        ),
      ),
    );
  }
}