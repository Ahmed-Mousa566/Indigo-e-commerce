
import 'package:e_commerce/feature/home/presentation/views/widgets/add_button.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/deal_details.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/deal_image.dart';
import 'package:flutter/material.dart';


class DealItem extends StatelessWidget {
  const DealItem({super.key, this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 168,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [const DealImage(),
        DealDetails(),
        
        
        ],
      ),
    );
  }
}

