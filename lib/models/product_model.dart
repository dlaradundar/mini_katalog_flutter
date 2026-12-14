import 'package:flutter/material.dart';
import '../utils/price_formatter.dart';

class Product {
  final int id;
  final String name;
  final String subtitle;
  final double price;
  final String category;
  final String iconKey;
  final Color gradientStart;
  final Color gradientEnd;
  final String description;
  final Map<String, String> specifications;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.category,
    required this.iconKey,
    required this.gradientStart,
    required this.gradientEnd,
    required this.description,
    required this.specifications,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specifications'] as Map<String, dynamic>? ?? {};
    final parsedSpecs = rawSpecs.map(
      (key, value) => MapEntry(key.toString(), value.toString()),
    );

    return Product(
      id: (json['id'] as num).toInt(),
      name: json['name']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      price: (json['price'] as num).toDouble(),
      category: json['category']?.toString() ?? '',
      iconKey: json['iconKey']?.toString() ?? 'device',
      gradientStart: _parseHexColor(json['gradientStart']?.toString(), const Color(0xFFF5F5F7)),
      gradientEnd: _parseHexColor(json['gradientEnd']?.toString(), const Color(0xFFE5E5EA)),
      description: json['description']?.toString() ?? '',
      specifications: parsedSpecs,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'price': price,
      'category': category,
      'iconKey': iconKey,
      'gradientStart': _colorToHex(gradientStart),
      'gradientEnd': _colorToHex(gradientEnd),
      'description': description,
      'specifications': specifications,
    };
  }

  String get formattedPrice => PriceFormatter.format(price);

  IconData get displayIcon {
    switch (iconKey) {
      case 'airpods_pro':
        return Icons.earbuds_rounded;
      case 'airpods_max':
        return Icons.headphones_rounded;
      case 'homepod':
      case 'homepod_mini':
        return Icons.speaker_rounded;
      case 'iphone':
        return Icons.phone_iphone_rounded;
      case 'macbook':
        return Icons.laptop_mac_rounded;
      case 'ipad':
        return Icons.tablet_mac_rounded;
      case 'watch':
        return Icons.watch_rounded;
      default:
        return Icons.devices_rounded;
    }
  }

  bool get isDarkSurface {
    return gradientStart.computeLuminance() < 0.25;
  }

  static Color _parseHexColor(String? hex, Color fallback) {
    if (hex == null || hex.isEmpty) return fallback;
    final clean = hex.replaceAll('#', '');
    if (clean.length == 6) {
      return Color(int.parse('FF$clean', radix: 16));
    }
    if (clean.length == 8) {
      return Color(int.parse(clean, radix: 16));
    }
    return fallback;
  }

  static String _colorToHex(Color color) {
    final value = color.toARGB32() & 0x00FFFFFF;
    return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
}
