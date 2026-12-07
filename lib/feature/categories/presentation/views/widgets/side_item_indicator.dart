import 'package:e_commerce/core/utils/constant.dart';
import 'package:flutter/material.dart';

class SideItemIndicator extends StatelessWidget {
  const SideItemIndicator({super.key, required this.isSelected});
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 64,
      color: isSelected ? Constant.kPrimaryColor : Colors.transparent,
    );
  }
}