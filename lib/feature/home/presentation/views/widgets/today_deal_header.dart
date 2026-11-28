import 'package:e_commerce/core/utils/constant.dart';
import 'package:e_commerce/core/utils/widgets/custm_text.dart';
import 'package:flutter/material.dart';

class TodayDealHeader extends StatelessWidget {
  const TodayDealHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          const CustomText(
            text: "Today's Deals",
            color: Colors.black,
            size: 20,
          ),
          Spacer(),

          GestureDetector(
            onTap: null,
            child: const CustomText(
              text: 'See all',
              color: Constant.kLinkColor,
              size: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
