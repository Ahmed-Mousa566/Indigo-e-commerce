import 'package:e_commerce/core/utils/constant.dart';
import 'package:e_commerce/core/utils/widgets/custm_text.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/add_button.dart';
import 'package:flutter/material.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({super.key, this.onPressed, this.discount = true});
  final void Function()? onPressed;
  final bool? discount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomText(
                text: 'Apple',
                color: Constant.kPrimaryColor,
                size: 11,
                fontWeight: FontWeight.bold,
              ),
              const Spacer(),
              const Icon(Icons.star, color: Colors.amber, size: 14),
              const SizedBox(width: 2),
              CustomText(
                text: '4.8',
                color: Colors.black,
                size: 12,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          const SizedBox(height: 2),
          CustomText(
            text: 'iphon',
            color: Colors.black,
            size: 13,
            maxLines: 1,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              CustomText(
                text: 'EGP 100',
                color: Colors.black,
                size: 16,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(width: 8),
              if (discount == true)
                const Text(
                  'EGP 125',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
          SizedBox(height: 4),
          AddButton(),
        ],
      ),
    );
  }
}
