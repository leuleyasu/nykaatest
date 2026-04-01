import 'package:flutter/material.dart';

import 'animated_hint_text_field.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Color(0xFF8A7B83),
                size: 22,
              ),
              const SizedBox(width: 4),
              Text(
                'NYKAA',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFFE91E63),
                  fontStyle: FontStyle.italic,
                  letterSpacing: 0.8,
                ),
              ),
              const Spacer(),
              const _HeaderIcon(icon: Icons.notifications_none_rounded),
              const SizedBox(width: 17),
              const _HeaderIcon(icon: Icons.favorite_border_rounded),
              const SizedBox(width: 17),
              const _CartIcon(),
            ],
          ),
          const SizedBox(height: 10),
          const AnimatedHintTextField(

            hints: [
              'Search for lip products',
              'Search for skincare',
              'Search for perfumes',
              'Search for hair essentials',
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: const Color(0xFF8A7B83), size: 22);
  }
}

class _CartIcon extends StatelessWidget {
  const _CartIcon();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(
          Icons.shopping_bag_outlined,
          color: Color(0xFF8A7B83),
          size: 22,
        ),
        Positioned(
          right: -3,
          top: -5,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Color(0xFFE91E63),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              '2',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
