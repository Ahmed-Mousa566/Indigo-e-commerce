import 'package:e_commerce/feature/categories/presentation/views/widgets/category_side_item.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/category_model.dart';
import 'package:flutter/material.dart';

class CategoryListViewBar extends StatelessWidget {
  const CategoryListViewBar({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onSelected,
  });
  final List<CategoryModel> categories;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      color: const Color(0xFFF6F3F2),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 4),
        itemBuilder: (_, index) => CategorySideItem(
          category: categories[index],
          isSelected: index == selectedIndex,
          onTap: () => onSelected(index),
        ),
      ),
    );
  }
}