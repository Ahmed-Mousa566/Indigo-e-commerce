import 'package:e_commerce/core/utils/constant.dart';
import 'package:e_commerce/feature/categories/presentation/views/widgets/categories_content.dart';
import 'package:e_commerce/feature/categories/presentation/views/widgets/category_listview_bar.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/category_model.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class CategoriesViewBody extends StatefulWidget {
  const CategoriesViewBody({super.key});

  @override
  State<CategoriesViewBody> createState() => _CategoriesViewBodyState();
}

class _CategoriesViewBodyState extends State<CategoriesViewBody> {
  int selectedIndex = 0;

  void _select(int index) => setState(() => selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constant.kBackground,
      body: Expanded(
        child: Column(
          children: [
            CustomAppbar(title: 'Categories'),
            Expanded(
              child: Row(
                children: [
                  CategoryListViewBar(
                    categories: dummyCategories,
                    selectedIndex: selectedIndex,
                    onSelected: _select,
                  ),
                  CategoryContent(category: dummyCategories[selectedIndex]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
