import 'package:e_commerce/feature/home/presentation/views/widgets/categories_header.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/card_list.dart';
import 'package:flutter/material.dart';

class DealSection extends StatelessWidget {
  const DealSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        CategoriesHeader(text: "Today's deals"),
        SizedBox(height: 12),
        CardList(),
      ],
    );
  }
}
