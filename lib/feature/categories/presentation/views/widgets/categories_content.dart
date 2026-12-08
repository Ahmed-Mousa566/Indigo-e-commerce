import 'package:e_commerce/core/utils/widgets/custm_text.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/category_model.dart';
import 'package:flutter/material.dart';

/// The right side of the categories page: shows the selected category.
class CategoryContent extends StatelessWidget {
  const CategoryContent({super.key, required this.category});
  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    // TODO: replace with the real content (banner + groups + sub categories)
    return Center(
      child: CustomText(text: category.name, color: Colors.black, size: 22),
    );
  }
}