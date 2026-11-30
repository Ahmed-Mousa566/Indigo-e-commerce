import 'package:e_commerce/feature/home/presentation/views/widgets/card_list.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/categories_header.dart';
import 'package:flutter/material.dart';

class FeaturedSection extends StatelessWidget {
  const FeaturedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [

        CategoriesHeader(text: "Featured Products"),
        SizedBox(height:  8),
        CardList(),
       
      ],
    );
  }
}