import 'package:e_commerce/feature/home/presentation/views/widgets/deal_header.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/deal_list.dart';
import 'package:flutter/material.dart';

class DealSection extends StatelessWidget {
  const DealSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
       DealHeader(),
            SizedBox(height: 12),
            DealsList(),
],
    );
  }
}