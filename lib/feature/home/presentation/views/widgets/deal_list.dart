import 'package:e_commerce/feature/home/presentation/views/widgets/deal_item.dart';
import 'package:flutter/material.dart';

class TodayDealsList extends StatelessWidget {
  const TodayDealsList({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, index) => DealItem(
        ),
      ),
    );
  }
}
