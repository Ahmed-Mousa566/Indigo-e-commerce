import 'package:e_commerce/core/utils/widgets/custm_text.dart';
import 'package:e_commerce/feature/categories/presentation/views/widgets/categories_view_body.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/home_view_body.dart';
import 'package:e_commerce/feature/layout/presentation/views/widgets/custom_bottom_nav.dart';
import 'package:flutter/material.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeViewBody(),
    CategoriesViewBody(),
    CustomText(text: 'Wishlist'),
    CustomText(text: 'Cart'),
    CustomText(text: 'Profile'),
   
  ];

  void _changeTab(int index) => setState(() => currentIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: _changeTab,
        wishlistCount: 3,
        cartCount: 2,
      ),
    );
  }
}