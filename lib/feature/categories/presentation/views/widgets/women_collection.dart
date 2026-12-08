import 'package:e_commerce/feature/home/presentation/views/widgets/card_image.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/categories_header.dart';
import 'package:flutter/material.dart';

class WomenCollection extends StatelessWidget {
  const WomenCollection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
          CategoriesHeader(text: "Women's Collection"),
            SizedBox(height: 8),
          CardImage( image : Image.asset('assets/images/Margin.png', fit: BoxFit.cover),),],);
  }
}