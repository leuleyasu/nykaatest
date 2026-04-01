import 'package:flutter/material.dart';

import '../../data/home_mock_data.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 72,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x12000000),
              blurRadius: 12,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            const _BrandLogoSlot(),
            Container(
              width: 1,
              height: 30,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              color: const Color(0xFFB8D8CC),
            ),
            Expanded(
              child: Row(
                children: List.generate(bottomNavItems.length, (index) {
                  final item = bottomNavItems[index];
                  final isSelected = index == 0;
                  return Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        index == 0
                            ? Text(
                                'N',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: const Color(0xFFE91E63),
                                  fontWeight: FontWeight.w900,
                                  fontStyle: FontStyle.italic,
                                  height: 1,
                                ),
                              )
                            : Icon(
                                item.icon,
                                color: const Color(0xFF62535A),
                              ),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isSelected ? const Color(0xFFE91E63) : const Color(0xFF62535A),
                            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}

class _BrandLogoSlot extends StatelessWidget {
  const _BrandLogoSlot();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 58,
        height: 36,
        color: const Color(0xFFD9FFF1),
        padding: const EdgeInsets.all(2),
        child: Image.asset(
          'assets/images/nykaa-pay-day-sale.jpg',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
