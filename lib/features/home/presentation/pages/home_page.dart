import 'package:flutter/material.dart';

import '../widgets/announcement_ticker.dart';
import '../widgets/banner_cards.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_header.dart';
import '../widgets/promo_category_row.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const HomeBottomNav(),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(),
              AnnouncementTicker(),
              PromoCategoryRow(),
              // SizedBox(height: ),
              HeroBannerCarousel(),
              SizedBox(height: 10),
              SecondaryPromoSection(),
              SizedBox(height: 5),
              LaunchAlertCard(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondaryPromoSection extends StatelessWidget {
  const SecondaryPromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SecondaryPromoCard(),
        ),
        SizedBox(height: 14),
        // QuickShortcutsRow(),
      ],
    );
  }
}
