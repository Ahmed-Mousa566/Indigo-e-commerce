import 'package:flutter/material.dart';

const Map<String, IconData> _categoryIcons = {
  'fashion': Icons.checkroom,
  'electronics': Icons.headphones,
  'home': Icons.chair_outlined,
  'beauty': Icons.spa_outlined,
  'sports': Icons.fitness_center,
  'baby': Icons.child_care_outlined,
  'books': Icons.menu_book_outlined,
};

/// Returns the icon of a category by its slug.
IconData categoryIcon(String slug) {
  return _categoryIcons[slug] ?? Icons.category_outlined;
}