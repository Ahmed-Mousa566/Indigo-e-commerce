import 'package:e_commerce/core/utils/constant.dart';
import 'package:e_commerce/feature/layout/presentation/views/widgets/nav_bar_icon.dart';
import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.wishlistCount = 0,
    this.cartCount = 0,
  });
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int wishlistCount;
  final int cartCount;

  BottomNavigationBarItem _item(IconData icon, String label, {int count = 0}) {
    return BottomNavigationBarItem(
      icon: NavBadgeIcon(icon: icon, count: count),
      label: label,
    );
  }

  List<BottomNavigationBarItem> _buildItems() {
    return [
      _item(Icons.home_outlined, 'Home'),
      _item(Icons.category_outlined, 'Categories'),
      _item(Icons.favorite_border, 'Wishlist', count: wishlistCount),
      _item(Icons.shopping_bag_outlined, 'Cart', count: cartCount),
      _item(Icons.person_outline, 'Profile'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: _buildItems(),
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 10,
      selectedItemColor: Constant.kPrimaryColor,
      unselectedItemColor: Constant.kSubTittle,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
    );
  }
}