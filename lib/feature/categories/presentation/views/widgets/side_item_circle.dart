import 'package:e_commerce/core/utils/category_icons.dart';
import 'package:e_commerce/core/utils/constant.dart';
import 'package:flutter/material.dart';

class SideItemCircle extends StatelessWidget {
  const SideItemCircle({
    super.key,
    required this.slug,
    required this.isSelected,
  });
  final String slug;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? Constant.kPrimaryColor : const Color(0xFFEAE7E7),
      ),
      child: Icon(
        categoryIcon(slug),
        size: 20,
        color: isSelected ? Colors.white : Constant.kSubTittle,
      ),
    );
  }
}