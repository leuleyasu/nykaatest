import 'package:flutter/material.dart';

class PromoCategory {
  const PromoCategory({
    required this.title,
    required this.colors,
    this.imagePath,
  });

  final String title;
  final List<Color> colors;
  final String? imagePath;
}

class ShortcutItem {
  const ShortcutItem({
    required this.title,
    required this.subtitle,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final List<Color> colors;
}

class PromoBanner {
  const PromoBanner({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.colors,
  });

  final String tag;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final List<Color> colors;
}

class BottomNavItemData {
  const BottomNavItemData({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

const announcementMessages = <String>[
  'FREE SHIPPING ON ALL ORDERS ABOVE ₹299.',
  'SALE IS LIVE! EXTRA SAVINGS ON TOP BRANDS.',
  'NEW APP USERS GET SPECIAL FIRST ORDER OFFERS.',
];

const promoCategories = <PromoCategory>[
  PromoCategory(
    title: '30 Mins',
    colors: [Color(0xFFFFD4E5), Color(0xFFFFF3B5)],
    imagePath: 'assets/images/nykaa-pay-day-sale.jpg',
  ),
  PromoCategory(
    title: 'Pink Sale',
    colors: [Color(0xFFFFB6D9), Color(0xFFFFE3F0)],
    imagePath: 'assets/images/nykaa-pay-day-sale.jpg',
  ),
  PromoCategory(
    title: 'Top 20',
    colors: [Color(0xFFFFD76A), Color(0xFFFFF0B5)],
    imagePath: 'assets/images/nykaa-pay-day-sale.jpg',
  ),
  PromoCategory(
    title: 'Luxe',
    colors: [Color(0xFF1F1725), Color(0xFF6E4B61)],
    imagePath: 'assets/images/nykaa-pay-day-sale.jpg',
  ),
  PromoCategory(
    title: 'Makeup',
    colors: [Color(0xFFB85C51), Color(0xFFE8B4A6)],
    imagePath: 'assets/images/nykaa-pay-day-sale.jpg',
  ),
  PromoCategory(
    title: 'Skincare',
    colors: [Color(0xFF7CC6C8), Color(0xFFC9F1F3)],
    imagePath: 'assets/images/nykaa-pay-day-sale.jpg',
  ),
];

const quickShortcuts = <ShortcutItem>[
  ShortcutItem(
    title: 'PAYDAY',
    subtitle: 'SALES',
    colors: [Color(0xFF87F0E0), Color(0xFF0EA5A4)],
  ),
  ShortcutItem(
    title: 'Luxe',
    subtitle: 'Edit',
    colors: [Color(0xFFFFC7DA), Color(0xFFFF8AB6)],
  ),
  ShortcutItem(
    title: 'Explore',
    subtitle: 'Now',
    colors: [Color(0xFFFFF0A8), Color(0xFFFFBD59)],
  ),
];

const heroBanners = <PromoBanner>[
  PromoBanner(
    tag: 'NYKAA',
    title: 'BEST IN BEAUTY 2026',
    subtitle: 'CLICK TO VOTE\nFOR YOUR FAVOURITES',
    buttonLabel: 'Vote Now',
    colors: [Color(0xFFFFB7E7), Color(0xFFFFE991)],
  ),
  PromoBanner(
    tag: 'PINK FRIDAY',
    title: 'MEGA BEAUTY DEALS',
    subtitle: 'UP TO 50% OFF\nON CULT FAVOURITES',
    buttonLabel: 'Shop Sale',
    colors: [Color(0xFFFFA2C9), Color(0xFFFFD8E8)],
  ),
  PromoBanner(
    tag: 'LUXE EDIT',
    title: 'PREMIUM PICKS',
    subtitle: 'DISCOVER TRENDING\nMAKEUP AND SKIN',
    buttonLabel: 'Explore',
    colors: [Color(0xFFF9D9A7), Color(0xFFFFF2D3)],
  ),
];

const secondaryBanner = PromoBanner(
  tag: 'FREE NIVEA SERUM',
  title: 'Extra 20% Off',
  subtitle: 'on your 1st App Order',
  buttonLabel: 'SHOP NOW',
  colors: [Color(0xFFFF96C4), Color(0xFFE2558E)],
);

const launchBanner = PromoBanner(
  tag: 'Exclusive Launch Alert!',
  title: 'You saw it here first.',
  subtitle: 'Shop now!',
  buttonLabel: 'Explore',
  colors: [Color(0xFFFFEFE7), Color(0xFFFFC8AD)],
);

const bottomNavItems = <BottomNavItemData>[
  BottomNavItemData(label: 'Home', icon: Icons.home_outlined),
  BottomNavItemData(label: 'Categories', icon: Icons.grid_view_rounded),
  BottomNavItemData(label: 'Play', icon: Icons.play_circle_outline_rounded),
  BottomNavItemData(label: 'Account', icon: Icons.person_outline_rounded),
];
