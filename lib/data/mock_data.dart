import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product_model.dart';

class MockData {
  static const String _productsAssetPath = 'assets/data/products.json';

  static Future<List<Product>> loadProducts() async {
    try {
      final String jsonString = await rootBundle.loadString(_productsAssetPath);
      final List<dynamic> decodedList = jsonDecode(jsonString) as List<dynamic>;
      return decodedList
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return _fallbackProducts;
    }
  }

  static final List<Product> _fallbackProducts = [
    Product.fromJson({
      'id': 1,
      'name': 'AirPods Pro (2nd Gen)',
      'subtitle': 'Adaptive Audio',
      'price': 249,
      'category': 'Audio',
      'iconKey': 'airpods_pro',
      'gradientStart': '#F5F5F7',
      'gradientEnd': '#E5E5EA',
      'description':
          'Rebuilt from the sound up with up to 2x more Active Noise Cancellation and Adaptive Audio.',
      'specifications': {
        'CHIP': 'Apple H2',
        'BATTERY': 'Up to 6 hrs',
        'CHARGING': 'USB-C MagSafe',
      },
    }),
    Product.fromJson({
      'id': 5,
      'name': 'iPhone 15 Pro',
      'subtitle': 'Titanium. So strong.',
      'price': 999,
      'category': 'iPhone',
      'iconKey': 'iphone',
      'gradientStart': '#F2F2F4',
      'gradientEnd': '#E0E0E5',
      'description':
          'Forged in aerospace-grade titanium and powered by the A17 Pro chip.',
      'specifications': {
        'CHIP': 'A17 Pro',
        'DISPLAY': '6.1-inch OLED',
        'BODY': 'Titanium',
      },
    }),
  ];
}
