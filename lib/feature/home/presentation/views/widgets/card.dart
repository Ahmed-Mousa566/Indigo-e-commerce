import 'package:e_commerce/feature/home/presentation/views/widgets/card_details.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/card_image.dart';
import 'package:flutter/material.dart';

class Card extends StatelessWidget {
  const Card({super.key, this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(70),
            blurRadius: 5,
            offset: const Offset(4, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [ CardImage( image : Image.asset('assets/images/Margin.png', fit: BoxFit.cover),), CardDetails(discount: false)],
      ),
    );
  }
}
