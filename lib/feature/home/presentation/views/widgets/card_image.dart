import 'package:e_commerce/core/utils/constant.dart';
import 'package:e_commerce/core/utils/widgets/custm_text.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/favorite_button.dart';
import 'package:flutter/material.dart';

class CardImage extends StatelessWidget {
  const CardImage({super.key, this.discount});
  final int? discount;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 120,
              width: double.infinity,
              color: Colors.white,
              child: Image.asset('assets/images/Margin.png',
               fit: BoxFit.cover),
            ),
          ),
        ),
        if (discount != null) DiscountBadge(),

        const FavoriteButton(),
      ],
    );
  }
}

// 2) بادج الخصم
class DiscountBadge extends StatelessWidget {
  const DiscountBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 19,
      left: 19,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          color: Constant.kPrimaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: CustomText(
          text: '-20%',
          color: Colors.white,
          size: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
