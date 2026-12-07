import 'package:e_commerce/core/utils/constant.dart';
import 'package:e_commerce/core/utils/widgets/custm_text.dart';
import 'package:flutter/material.dart';

class SideItemLabel extends StatelessWidget {
  const SideItemLabel({
    super.key,
    required this.text,
    required this.isSelected,
  });
  final String text;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text: text,
      size: 12,
      maxLines: 1,
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      color: isSelected ? Constant.kPrimaryColor : Constant.kSubTittle,
    );
  }
}