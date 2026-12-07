import 'package:e_commerce/feature/categories/presentation/views/widgets/side_item_circle.dart';
import 'package:e_commerce/feature/categories/presentation/views/widgets/side_item_indicator.dart';
import 'package:e_commerce/feature/categories/presentation/views/widgets/side_item_label.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/category_model.dart';
import 'package:flutter/material.dart';

class CategorySideItem extends StatelessWidget {
  const CategorySideItem({
    super.key,
    required this.category,
    required this.isSelected,
    this.onTap,
  });
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback? onTap;

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: isSelected ? Colors.white : Colors.transparent,
      borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
    );
  }

  Widget _buildContent() {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SideItemCircle(slug: category.slug, isSelected: isSelected),
          const SizedBox(height: 6),
          SideItemLabel(text: category.name, isSelected: isSelected),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: _buildDecoration(),
        child: Row(
          children: [
            SideItemIndicator(isSelected: isSelected),
            _buildContent(),
          ],
        ),
      ),
    );
  }
}