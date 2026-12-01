import 'package:e_commerce/feature/home/presentation/views/widgets/categories_section.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/custom_home_appbar.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/deal_section.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/featured_section.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/home_header.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/photo_offer.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/search_bar.dart';

import 'package:flutter/material.dart';

// page padding 16
class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomHomeAppbar(title: "Home"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8),
            HomeHeader(),
            SizedBox(height: 8),
            SearchFailed(),
            SizedBox(height: 8),
            PhotoOffer(),
            CategoriesSection(),
            DealSection(),
            SizedBox(height: 20),

            FeaturedSection(),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
