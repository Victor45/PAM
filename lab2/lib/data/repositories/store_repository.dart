import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:lab2/data/repositories/product_not_found_exception.dart';

import '../models/home/home_data.dart';
import '../models/product/product.dart';

class StoreRepository {
  static const String _path = 'assets/data/products.json';

  Future<Map<String, dynamic>> _loadJson() async {
    final raw = await rootBundle.loadString(_path);
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<HomeData> getHomeData() async {
    await Future.delayed(const Duration(seconds: 2));
    final json = await _loadJson();
    return HomeData.fromJson(json['homePage'] as Map<String, dynamic>);
  }

  Future<Product> getProduct(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    final json = await _loadJson();
    final product = (json['productPage'] as Map<String, dynamic>)['product']
      as Map<String, dynamic>;
    if(product['id'] != id) {
      throw ProductNotFoundException(id);
    }
    return Product.fromJson(product);
  }
}