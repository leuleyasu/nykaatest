import 'package:flutter/material.dart';

import '../../data/home_mock_data.dart';

class PromoCategoryRow extends StatelessWidget {
  const PromoCategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final item = promoCategories[index];
          final showTitle = index != 1;

          return SizedBox(
            width: 72,
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: item.colors),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _PromoCategoryArtwork(
                    title: item.title,
                    index: index,
                  ),
                ),
                const SizedBox(height: 8),
                if (showTitle)
                  index == 0
                      ? const _NykaaNowTitle()
                      : Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF44353D),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
              ],
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: promoCategories.length,
      ),
    );
  }
}

class _PromoCategoryArtwork extends StatelessWidget {
  const _PromoCategoryArtwork({
    required this.title,
    required this.index,
  });

  final String title;
  final int index;

  @override
  Widget build(BuildContext context) {
    final icons = <IconData>[
      Icons.flash_on_rounded,
      Icons.local_offer_rounded,
      Icons.workspace_premium_rounded,
      Icons.diamond_rounded,
      Icons.face_retouching_natural_rounded,
      Icons.spa_rounded,
    ];

    final badges = <String>[
      '30',
      'SALE',
      'TOP',
      'LUXE',
      'GLAM',
      'CARE',
    ];

    return Stack(
      children: [
        Positioned(
          top: -10,
          right: -8,
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.28),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          bottom: -12,
          left: -10,
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badges[index],
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: const Color(0xFF33232C),
                fontWeight: FontWeight.w900,
                fontSize: 8,
                height: 1,
              ),
            ),
          ),
        ),
        Align(
          child: Icon(
            icons[index],
            size: 24,
            color: Colors.white.withValues(alpha: 0.92),
          ),
        ),
        Positioned(
          right: 7,
          bottom: 6,
          child: Text(
            title.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 7,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }
}

class _NykaaNowTitle extends StatelessWidget {
  const _NykaaNowTitle();

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          letterSpacing: -0.2,
        ),
        children: const [
          TextSpan(
            text: 'NYKAA',
            style: TextStyle(color: Color(0xFFE91E63)),
          ),
          TextSpan(
            text: 'NOW',
            style: TextStyle(color: Color(0xFF22141D)),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.visible,
    );
  }
}
