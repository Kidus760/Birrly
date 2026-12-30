import 'package:birrly_domain/birrly_domain.dart';
import 'package:flutter/material.dart';

/// Presentation-layer category wrapper combining pure-Dart [CategoryMeta]
/// with Flutter Material [IconData].
class CategoryInfo {
  const CategoryInfo({
    required this.key,
    required this.label,
    required this.icon,
    required this.color,
  });

  final String key;
  final String label;
  final IconData icon;
  final String color;

  Color get colorValue => Color(int.parse(color.replaceFirst('#', '0xFF')));
}

IconData iconForCategory(String key) {
  switch (key) {
    case 'income':
      return Icons.arrow_downward_rounded;
    case 'transfer':
      return Icons.swap_horiz_rounded;
    case 'transfer_own':
      return Icons.sync_alt_rounded;
    case 'telecom':
      return Icons.phone_android_rounded;
    case 'food':
      return Icons.restaurant_rounded;
    case 'transport':
      return Icons.directions_car_rounded;
    case 'shopping':
      return Icons.shopping_bag_outlined;
    case 'bills':
      return Icons.receipt_long_outlined;
    case 'health':
      return Icons.medical_services_outlined;
    default:
      return Icons.category_outlined;
  }
}

final List<CategoryInfo> kCategories = kCategoryMetas
    .map(
      (m) => CategoryInfo(
        key: m.key,
        label: m.label,
        icon: iconForCategory(m.key),
        color: m.color,
      ),
    )
    .toList(growable: false);

CategoryInfo catInfo(String key) {
  for (final c in kCategories) {
    if (c.key == key) return c;
  }
  return kCategories.last;
}
