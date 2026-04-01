import 'package:flutter/material.dart';

import '../../data/home_mock_data.dart';

class AnnouncementTicker extends StatefulWidget {
  const AnnouncementTicker({super.key});

  @override
  State<AnnouncementTicker> createState() => _AnnouncementTickerState();
}

class _AnnouncementTickerState extends State<AnnouncementTicker>
    with SingleTickerProviderStateMixin {
  static const _separator = '   •   ';
  late final AnimationController _controller;

  String get _tickerText => '${announcementMessages.join(_separator)}$_separator';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: const Color(0xFF0C8570),
      fontWeight: FontWeight.bold,
      fontSize: 14,
      letterSpacing: 0.2,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      color: const Color(0xFFD7FFF7),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 5,
            decoration: BoxDecoration(
              color: const Color(0xFF0C8570).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.campaign_outlined,
              size: 16,
              color: Color(0xFF0C8570),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final painter = TextPainter(
                  text: TextSpan(text: _tickerText, style: textStyle),
                  textDirection: TextDirection.ltr,
                  maxLines: 1,
                )..layout();

                final textWidth = painter.width;
                final viewWidth = constraints.maxWidth;
                final travelDistance = textWidth + viewWidth + 48;

                final seconds = (travelDistance / 55).clamp(8, 24).toDouble();
                final duration = Duration(milliseconds: (seconds * 1000).round());

                if (_controller.duration != duration) {
                  _controller
                    ..duration = duration
                    ..repeat();
                } else if (!_controller.isAnimating) {
                  _controller.repeat();
                }

                return SizedBox(
                  height: 18,
                  child: ClipRect(
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        final dx =
                            viewWidth - (_controller.value * travelDistance);
                        return Transform.translate(
                          offset: Offset(dx, 0),
                          child: child,
                        );
                      },
                      child: Text(
                        _tickerText,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.visible,
                        style: textStyle,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
